"""Check standalone layouts against the promoted GDS. Run from the project root.

    klayout -b -zz -r verification/sync_block_gds.py
    klayout -b -zz -r verification/sync_block_gds.py -rd action=export

Export preserves the physical cell names, local coordinates and dependencies.
Only filenames omit candidate prefixes and version suffixes. Fill references
are separate inputs.
"""
from pathlib import Path
from tempfile import TemporaryDirectory

import pya


BASE = Path("layout/sar_adc")
BLOCKS = BASE / "blocks"
GROUPS = {
    "cand_as2": "async_sar",
    "cand_cdac": "cdac",
    "cand_comp": "comparator",
    "cand_dr": "dac_rst",
    "cand_sh": "sample_hold",
}


def block_paths(top):
    paths = {}
    direct = set(top.each_child_cell())
    if not direct:
        raise ValueError("Expected a hierarchical layout")
    for index in top.called_cells():
        cell = top.layout().cell(index)
        prefix, _, name = cell.name.partition("__")
        if prefix in GROUPS:
            group = GROUPS[prefix]
        elif cell.name in ("dec_vref", "io_secondary_5p0"):
            group = name = cell.name
        elif index in direct:
            raise ValueError(f"Unknown top-level block {cell.name}")
        else:
            # Keep I/O protection primitives inside io_secondary_5p0.
            continue
        if cell.bbox().empty():
            if index in direct:
                raise ValueError(f"Empty top-level block {cell.name}")
            # Empty PDK device placeholders remain in their parent hierarchy.
            continue
        if name.endswith(("_v2", "_v3")):
            name = name[:-3]
        path = BLOCKS / group / (name + ".gds")
        if path in paths:
            raise ValueError(f"Duplicate destination {path}")
        paths[path] = cell
    return paths


def verify(path, cell):
    other = pya.Layout()
    other.read(str(path))
    source = cell.layout()
    # A GDS file does not store unused layers. Register the top's layer table
    # in memory so LayoutDiff compares even layers missing from this block.
    for info in source.layer_infos():
        other.layer(info)
    if (other.dbu != source.dbu or len(other.top_cells()) != 1
            or other.top_cell().name != cell.name
            or not pya.LayoutDiff().compare(cell, other.top_cell(), 0, 0)):
        raise ValueError(f"{path} differs from {cell.name}")


def export(path, cell):
    options = pya.SaveLayoutOptions()
    options.select_cell(cell.cell_index())
    options.gds2_write_timestamps = False
    options.gds2_max_cellname_length = 255
    path.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=path.parent) as tmp:
        output = Path(tmp) / path.name
        cell.layout().write(str(output), options)
        verify(output, cell)
        output.replace(path)


def main(mode):
    if mode not in ("check", "export"):
        raise ValueError("action must be check or export")
    layout = pya.Layout()
    layout.read(str(BASE / "sar_adc_top.gds"))
    top = layout.top_cell()
    if top.name != "sar_adc_top" or layout.dbu != 0.001:
        raise ValueError("Unexpected top cell or database unit")
    paths = block_paths(top)
    extras = {p for p in BLOCKS.rglob("*.gds")
              if p.parent != BLOCKS / "dummy_metal_fill"} - paths.keys()
    if extras:
        raise ValueError(f"Review obsolete layouts before syncing: {sorted(extras)}")
    for path, cell in sorted(paths.items()):
        if mode == "export":
            export(path, cell)
        verify(path, cell)
    print(f"Verified {len(paths)} standalone layouts against {top.name} at zero tolerance")


main(globals().get("action", "check"))
