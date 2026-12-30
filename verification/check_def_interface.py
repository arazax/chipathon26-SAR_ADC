"""Verify A49_BV alignment for the layout, SPICE interfaces, Xschem symbol and info.yaml.

Run from the repository root with KLayout in batch mode:
  klayout -b -zz -r verification/check_def_interface.py -rd archive=/path/to/A49.def.tgz
"""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import tarfile

import pya
import yaml


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(path):
    return sha256(Path(path).read_bytes()).hexdigest()


def ports(data, cell):
    match = re.search(r"(?im)^\.subckt[ \t]+" + cell + r"\b([^\n]*(?:\n\+[^\n]*)*)", data)
    require(match, f"Missing subcircuit {cell}")
    return match[1].replace("+", " ").split()


def layout_check(path, rectangles, boundary):
    layout = pya.Layout()
    layout.read(str(path))
    top = layout.top_cell()
    require(top.name == "sar_adc_top" and layout.dbu == 0.001, f"{path} top cell or grid")
    outline = list(top.shapes(layout.layer(0, 0)).each())
    require(
        len(outline) == 1
        and outline[0].is_box()
        and outline[0].box == boundary
        and top.bbox() == boundary,
        f"{path} boundary",
    )
    metal = pya.Region(top.shapes(layout.layer(36, 0)))
    labels = [s.text for s in top.shapes(layout.layer(36, 10)).each() if s.is_text()]
    require(Counter(t.string for t in labels) == Counter(rectangles.keys()), f"{path} labels")
    # Analog pad labels can lie on the common landing bar between DEF fingers.
    # RES_MK marks intentional Metal2 resistors separating control nets.
    resistors = pya.Region(top.shapes(layout.layer(110, 5)))
    polygons = list((metal - resistors).merged().each())
    on_bar = []
    for t in labels:
        boxes = rectangles[t.string]
        point = t.trans.disp.to_p()
        connected = [p for p in polygons if p.inside(point)]
        require(len(connected) == 1, f"{path} label off metal {t.string}")
        region = pya.Region(connected[0])
        touched = {
            name
            for name, pins in rectangles.items()
            if any(
                connected[0].bbox().overlaps(b) and not (region & pya.Region(b)).is_empty()
                for b in pins
            )
        }
        require(touched == {t.string}, f"{path} label {t.string} touches {touched}")
        if not any(b.contains(point) for b in boxes):
            on_bar.append(t.string)
        for box in boxes:
            require((pya.Region(box) - metal).is_empty(), f"{path} uncovered {t.string} {box}")
    return {
        "sha256": digest(path),
        "labels_on_named_metal": len(labels),
        "labels_between_fingers": sorted(on_bar),
        "fully_covered_rectangles": sum(map(len, rectangles.values())),
    }


def verify(archive_path):
    archive_sha = digest(archive_path)
    with tarfile.open(archive_path) as bundle:
        def read(suffix):
            return bundle.extractfile("A49/project_defs/BV/A49_BV" + suffix).read()

        spec = yaml.safe_load(read("_interface.yaml"))
        pad_map = yaml.safe_load(read("_pad_map.yaml"))
        stub = ports(read("_stub.spice").decode(), "A49_BV")
        definition = read(".def")
    require(
        spec["diearea_dbu"] == [0, 0, 121000, 222000]
        and b"UNITS DISTANCE MICRONS 200 ;" in definition
        and b"DIEAREA ( 0 0 ) ( 121000 222000 ) ;" in definition,
        "Unexpected die area",
    )
    boundary = pya.Box(*(5 * n for n in spec["diearea_dbu"]))
    pins = yaml.safe_load(Path("info.yaml").read_text())["pins"]
    pads = [pad for pad in pad_map["pads"] if "pin_name" in pad]
    require(len(pins) == len(pads) == 14, "Functional pad count")
    for i, (pin, pad) in enumerate(zip(pins, pads)):
        require(
            (pin["name"], pin["io_type"], i)
            == (pad["pin_name"], pad["io_type"], pad["pin_index"]),
            f"Pad {i}",
        )
    rectangles = {}
    for pin in spec["pins"]:
        name = pin["project_pin"]
        boxes = []
        for rect in pin["rectangles"]:
            coords = rect["translated_user"]
            absolute = [v + offset for v, offset in zip(coords, spec["origin_dbu"] * 2)]
            require(
                rect["routing_layer"] == "Metal2" and absolute == rect["extended_top_level"],
                f"{name} pad translation",
            )
            boxes.append(pya.Box(*(5 * n for n in coords)))
        require(name not in rectangles and boxes, f"Duplicate or empty pin {name}")
        rectangles[name] = boxes
    require(
        len(rectangles) == 97
        and sum(map(len, rectangles.values())) == 121
        and Counter(stub) == Counter(rectangles.keys()),
        "Pin or rectangle count",
    )
    layouts = [Path("layout/sar_adc/sar_adc_top.gds")]
    netlists = [
        Path("cdl/sar_adc_top.spice"),
        Path("netlist/sar_adc_top_klayout_lvs.spice"),
        Path("netlist/sar_adc_top.spice"),
        Path("netlist/sar_adc_top_golden.spice"),
    ]
    for path in netlists:
        require(ports(path.read_text(), "sar_adc_top") == stub, f"{path} port order")
    symbol = Path("xschem/sar_adc/sar_adc_top.sym")
    directions = {"INPUT": "in", "OUTPUT": "out", "INOUT": "inout"}
    expected = {p["project_pin"]: directions[p["direction"]] for p in spec["pins"]}
    terminals = re.findall(
        r"^B 5 .*?\{name=(\S+) dir=(\w+)\}", symbol.read_text(), re.M
    )
    require([name for name, _ in terminals] == stub, f"{symbol} port order")
    for name, direction in terminals:
        require(direction == expected[name], f"{symbol} direction of {name}")
    return {
        "functional_pads": len(pins),
        "info_yaml_sha256": digest("info.yaml"),
        "archive_sha256": archive_sha,
        "def_sha256": sha256(definition).hexdigest(),
        "boundary_um": [0, 0, 605, 1110],
        "ports_in_stub_order": len(stub),
        "xschem_symbol_sha256": digest(symbol),
        "netlists": {str(p): digest(p) for p in netlists},
        "layouts": {str(p): layout_check(p, rectangles, boundary) for p in layouts},
    }


print(json.dumps(verify(archive), indent=2))  # archive comes from KLayout's -rd argument.
