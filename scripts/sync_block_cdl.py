#!/usr/bin/env python3
"""Export include-ready block CDLs from the 97-port Magic/Netgen reference."""

import argparse
from graphlib import TopologicalSorter
from pathlib import Path
import re

CDL = Path(__file__).resolve().parents[1] / "cdl"
TOP = "sar_adc_top"
PDK = {"nfet_03v3", "pfet_03v3", "cap_mim_2f0_m4m5_noshield", "rm2", "ppolyf_u"}


def file_stem(name: str) -> str:
    """Use stable filenames while preserving the verified subcircuit names."""
    fingers = {
        "async_nand2_s2": "async_nand2_single_finger",
        "async_nand2_s4_nf2": "async_nand2_double_finger",
    }
    return fingers.get(name, re.sub(r"_v\d+$", "", name))


def block_decks(source: str) -> dict[str, str]:
    """Copy each reachable definition and its dependencies in source order."""
    definitions = {}
    ports = {}
    name = None
    lines = source.splitlines(keepends=True)
    for i, line in enumerate(lines):
        fields = line.lower().split()
        if not fields:
            continue
        if fields[0] == ".subckt":
            cell = fields[1]
            if name or cell in definitions or not re.fullmatch(r"[a-z0-9_]+", cell):
                raise ValueError(f"Invalid or duplicate subcircuit at line {i + 1}")
            start, name = i, cell
            ports[name] = len(fields) - 2
        elif fields[0] == ".ends":
            if not name or fields[1:] != [name]:
                raise ValueError(f"Mismatched .ends at line {i + 1}")
            definitions[name] = "".join(lines[start:i + 1])
            name = None
        elif fields[0].startswith("+"):
            raise ValueError(f"Expected single-line statements at line {i + 1}")
    if name or ports.get(TOP) != 97:
        raise ValueError("Expected complete definitions and a 97-port sar_adc_top")

    deps = {cell: set() for cell in definitions}
    for cell, body in definitions.items():
        for line in body.lower().splitlines():
            if not line.lstrip().startswith("x"):
                continue
            # In this reference, X instances end in a cell and optional key=value pairs.
            fields = re.split(r"\s+\w+\s*=", line, maxsplit=1)[0].split()
            target = fields[-1]
            if target in PDK:
                continue
            if ports.get(target) != len(fields) - 2:
                raise ValueError(f"{cell}: unknown cell or pin count mismatch in {line}")
            deps[cell].add(target)

    closure = {}
    for cell in TopologicalSorter(deps).static_order():
        closure[cell] = {cell}.union(*(closure[child] for child in deps[cell]))

    decks = {}
    for cell in sorted(closure[TOP] - {TOP}):
        title = f"* {cell} generated from cdl/{TOP}.spice by scripts/sync_block_cdl.py\n"
        blocks = [body for key, body in definitions.items() if key in closure[cell] - {cell}]
        decks[cell] = title + "\n".join(blocks + [definitions[cell]])
    return decks


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="detect drift without writing files")
    args = parser.parse_args()
    source = CDL / f"{TOP}.spice"
    decks = block_decks(source.read_text())
    if len({file_stem(name) for name in decks}) != len(decks):
        raise ValueError("Multiple circuit variants would overwrite the same block file")
    extras = set(CDL.glob("*.spice")) - {source}
    stale = False
    for name, content in decks.items():
        path = CDL / f"{file_stem(name)}.spice"
        extras.discard(path)
        if path.exists() and path.read_bytes() == content.encode():
            continue
        if args.check:
            print(f"Missing or stale: {path.name}")
            stale = True
        else:
            path.write_text(content)
    for path in sorted(extras):
        print(f"Outside the active hierarchy, left untouched: {path.name}")
    if extras or stale:
        return 1
    print(f"Verified {len(decks)} block CDLs against {source.name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
