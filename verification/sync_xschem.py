"""Rebuild the editable Xschem hierarchy with --write. Check it with --netlist."""

import argparse
from collections import Counter
from math import ceil, sqrt
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
LIB = ROOT / "xschem"
DESIGN = LIB / "sar_adc"
sys.path.insert(0, str(ROOT / "scripts"))
from sync_block_cdl import TOP, block_decks, file_stem

HEADER = "v {xschem version=3.4.8RC file_version=1.3}"
PORTS = {"in": "ipin", "out": "opin", "inout": "iopin"}


def hierarchy():
    source = (ROOT / "cdl" / f"{TOP}.spice").read_text()
    active = block_decks(source).keys() | {TOP}
    cells = {}
    for cell in re.findall(r"(?ms)^\.subckt .*?^\.ends [^\n]+", source):
        header, *instances, end = cell.splitlines()
        _, name, *pins = header.split()
        if name in active:
            cells[name] = pins, [line.split() for line in instances if line.strip() and not line.startswith("*")]
    if cells.keys() != active:
        raise ValueError(f'Missing cell definitions: {active - cells.keys()}')
    return cells


def path(name):
    if name == TOP:
        return DESIGN / name
    if name in {"dac_rst", "dec_vref", "io_secondary_5p0", "sample_hold"}:
        group = name
    elif name.startswith(("strongarm_", "comp_", "async_nand2_s")):
        group = "comparator"
    elif name.startswith("dr_"):
        group = "dac_rst"
    elif name.startswith("cdac_"):
        group = "cdac"
    else:
        group = "async_sar"
    return DESIGN / "blocks" / group / file_stem(name)


def direction(cell, pin):
    p = pin.lower()
    if p in ("vdd", "vss", "asig5v", "to_gate") or cell in ("dec_vref", "dac_rst") and p != "sample_en":
        return "inout"
    if cell == TOP:
        if p in ("vin", "vref"):
            return "inout"
        return "in" if p in ("start", "done_in") or p.startswith("dout_in[") else "out"
    if cell == "async_sar":
        return "in" if p in ("start", "comp_out_p", "comp_done") else "out"
    if p in {"vhold", "vdac", "bot", "vo", "y", "output", "bit_out", "done", "comp_done"}:
        return "out"
    return "out" if re.fullmatch(r"q[0-7]?|out(_[pnb])?", p) else "in"


def terminals(name, pins):
    sides = [(i >= 49 if name == TOP else direction(name, p) != "in") for i, p in enumerate(pins)]
    count = Counter(sides)
    slot = Counter()
    for pin, right in zip(pins, sides):
        x = (220 if name == TOP else 160) * (1 if right else -1)
        y = 40 * slot[right] - 20 * (count[right] - 1)
        slot[right] += 1
        yield pin, x, y, direction(name, pin)


def symbol(name, pins):
    terms = list(terminals(name, pins))
    w = abs(terms[0][1]) - 20
    h = max(y for _, _, y, _ in terms) + 30
    lines = [HEADER, 'K {type=subcircuit\nformat="@name @pinlist @symname"\ntemplate="name=x1"}',
             f'P 4 5 {-w} {-h} {w} {-h} {w} {h} {-w} {h} {-w} {-h} {{}}',
             f'T {{@symname}} 0 {-h - 40} 0 0 0.32 0.32 {{hcenter=true}}',
             f'T {{@name}} 0 {h + 10} 0 0 0.25 0.25 {{hcenter=true layer=7}}']
    for pin, x, y, d in terms:
        side = 1 if x > 0 else -1
        lines.extend([f'B 5 {x-2.5} {y-2.5} {x+2.5} {y+2.5} {{name={pin} dir={d}}}',
                      f'L {7 if d == "inout" else 4} {x} {y} {side*w} {y} {{}}',
                      f'T {{{pin}}} {side*(w-8)} {y} 0 {int(x>0)} 0.25 0.25 {{vcenter=true}}'])
    return "\n".join(lines) + "\n"


def split_device(row):
    i = next((i for i, token in enumerate(row) if "=" in token), len(row))
    return row[0], row[1:i - 1], row[i - 1], row[i:]


def sections(name, rows):
    """Organize the largest arrays separately from the signal path."""
    def select(test):
        return [row for row in rows if test(row)]

    if name == TOP:
        yield "Conversion path and analog input protection", 4, select(lambda r: split_device(r)[2] != "rm2")
        for rail in ("vdd", "vss"):
            yield f"Pad control straps to {rail}", 8, select(lambda r: r[2:4] == [rail, "rm2"])
    elif name == "async_sar":
        bits = select(lambda r: re.fullmatch(r"x_(bit|nor_dq|nor_st)\d", r[0]))
        yield "Clock, reset, timing and output drivers", 5, select(lambda r: r not in bits)
        yield "Bit registers and DAC control", 6, bits
    elif name == "cdac_8bit":
        yield "Bottom plate switches", 5, select(lambda r: r[-1] == "cdac_switch_1b")
        yield "Unit capacitors ordered by bit", 16, select(lambda r: split_device(r)[2] == "cap_mim_2f0_m4m5_noshield")
    elif name == "io_secondary_5p0":
        yield "Analog input clamps and series resistor", 4, rows
    elif name == "dec_vref":
        yield "Reference decoupling", 5, rows
    else:
        groups = {"Logic": [], "PMOS": [], "NMOS": [], "Capacitors": []}
        for row in rows:
            model = split_device(row)[2]
            section = {"pfet_03v3": "PMOS", "nfet_03v3": "NMOS",
                       "cap_mim_2f0_m4m5_noshield": "Capacitors"}.get(model, "Logic")
            groups[section].append(row)
        for title, group in groups.items():
            if group:
                yield title, min(5, ceil(sqrt(len(group)))), group


def schematic(name, pins, rows, symbols):
    lines = [HEADER, "G {}", "K {}", "V {}", "S {}", "F {}", "E {}",
             "L 4 0 -30 600 -30 {}",
             f"T {{{file_stem(name)}}} 0 0 0 0 0.6 0.6 {{}}",
             f"T {{GF180MCU D   /   {len(pins)} ports   /   {len(rows)} instances}} 0 60 0 0 0.32 0.32 {{layer=7}}"]
    for i, pin in enumerate(pins):
        kind = PORTS[direction(name, pin)]
        x, y = 160 + 320 * (i // 10), 160 + 40 * (i % 10)
        lines.append(f"C {{{kind}.sym}} {x} {y} 0 0 {{name=p{i} lab={pin}}}")
    y = 220 + 40 * min(10, len(pins))
    number = 0
    groups = list(sections(name, rows))
    if Counter(tuple(r) for _, _, g in groups for r in g) != Counter(map(tuple, rows)):
        raise ValueError(f'Incomplete device grouping in {name}')
    for title, columns, group in groups:
        models = [split_device(row)[2] for row in group]
        pitch = 640 if any(m not in PRIMITIVES for m in models) else 400
        width = min(columns, len(group)) * pitch
        lines.extend([f"T {{{title}}} 0 {y} 0 0 0.4 0.4 {{layer=7}}",
                      f"L 4 0 {y + 40} {width} {y + 40} {{}}"])
        y += 80
        for start in range(0, len(group), columns):
            cells = [split_device(row) for row in group[start:start + columns]]
            height = max(abs(dy) for _, _, m, _ in cells for dx, dy in symbols[m][1])
            y += height + 100
            for j, (instance, nets, model, params) in enumerate(cells):
                x = pitch * j + pitch // 2
                sym, points = symbols[model]
                props = " ".join([f"name={instance}", *params])
                lines.append(f"C {{{sym}}} {x} {y} 0 0 {{{props}}}")
                if len(nets) != len(points):
                    raise ValueError(f"Incorrect terminal count for {instance} in {name}")
                for net, (dx, dy) in zip(nets, points):
                    number += 1
                    lines.append(f"C {{lab_wire.sym}} {x+dx} {y+dy} {2 if dx>0 else 0} 0 {{name=l{number} lab={net}}}")
            y += height + 100
        y += 40
    lines.append(f"L 4 0 {y} 400 {y} {{}}")
    return "\n".join(lines) + "\n"


PRIMITIVES = {s.stem: s for s in (DESIGN / "devices").glob("*.sym")}


def files(cells):
    symbols = {}
    for model, sym in PRIMITIVES.items():
        points = []
        for line in sym.read_text().splitlines():
            if line.startswith("B 5 "):
                x, y, x2, y2 = map(float, line.split()[2:6])
                points.append((int((x + x2) / 2), int((y + y2) / 2)))
        symbols[model] = sym.relative_to(LIB), points
    for name, (pins, _) in cells.items():
        sym = path(name).with_suffix(".sym")
        symbols[name] = sym.relative_to(LIB), [(x, y) for _, x, y, _ in terminals(name, pins)]
        yield sym, symbol(name, pins)
    for name, (pins, rows) in cells.items():
        yield path(name).with_suffix(".sch"), schematic(name, pins, rows, symbols)


def compare(text, cells):
    """Allow line wrapping, Xschem's commented top wrapper and instance reordering."""
    text = re.sub(r"\n\*?\+\s*", " ", text.replace("**.subckt ", ".subckt ").replace("**.ends", ".ends"))
    # Xschem uses each symbol filename as its cell name. Only translate cell tokens.
    names = {file_stem(name): name for name in cells}
    if len(names) != len(cells):
        raise ValueError("Duplicate symbol filename")
    seen = set()
    current = None
    for line in text.splitlines():
        if not line or line.startswith("*") or line == ".end":
            continue
        if line.startswith(".subckt "):
            _, name, *pins = line.split()
            name = names.get(name, name)
            if current or name in seen or name not in cells or cells[name][0] != pins:
                raise ValueError(f"Unexpected definition or pin order: {line}")
            current, rows = name, []
        elif line.startswith(".ends") and current:
            expected = Counter(map(tuple, cells[current][1]))
            actual = Counter(rows)
            if expected != actual:
                raise ValueError(f"{current} missing {list(expected-actual)[:2]}, extra {list(actual-expected)[:2]}")
            seen.add(current)
            current = None
        elif current:
            row = line.split()
            if row[-1] in names:
                row[-1] = names[row[-1]]
            rows.append(tuple(row))
        else:
            raise ValueError(f"Unexpected netlist line: {line}")
    if seen != cells.keys():
        raise ValueError(f"Missing cells: {cells.keys() - seen}")


def check_netlist(cells):
    with TemporaryDirectory() as out:
        result = subprocess.run(["xschem", "-n", "-s", "-x", "-q", "--rcfile", str(LIB / "xschemrc"),
                                 "-o", out, str(path(TOP).with_suffix(".sch"))],
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        text = Path(out, f"{TOP}.spice").read_text() if result.returncode in (0, 10) else ""
        if not text or re.search("floating node|short circuit|is missing|UNCONNECTED|error:", result.stdout + text, re.I):
            raise SystemExit("Xschem netlisting failed. " + result.stdout)
        compare(text, cells)
        print(f"Xschem matches {len(cells)} cells and {sum(len(rows) for _, rows in cells.values())} instances")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="replace design schematics and symbols from CDL")
    parser.add_argument("--netlist", action="store_true", help="export and compare the full hierarchy with Xschem")
    args = parser.parse_args()
    cells = hierarchy()
    views = dict(files(cells))
    if len(views) != 2 * len(cells):
        raise SystemExit('Duplicate schematic filename')
    for dest, content in views.items():
        if args.write:
            dest.parent.mkdir(exist_ok=True, parents=True)
            dest.write_text(content)
        if not dest.exists() or dest.read_text() != content:
            raise SystemExit(f"Missing or changed: {dest}")
    print(f"Checked {len(cells)} schematic and symbol pairs")
    if args.netlist:
        check_netlist(cells)


if __name__ == "__main__":
    main()
