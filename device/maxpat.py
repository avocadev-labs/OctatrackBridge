"""maxpat.py — small builder for Max patchers and Max for Live .amxd files, shared by the two device builders.

A Patch collects boxes and lines; save() writes the readable .maxpat, the .amxd (MIDI effect container) and nothing
else. join_scripts() makes the single-file scripts Max's classic JS needs (it has no module loader).
"""
import json
import os
import struct

HERE = os.path.dirname(os.path.abspath(__file__))
JS = os.path.join(HERE, "js")


class Patch:
    """One patcher: boxes, lines and the presentation size."""

    def __init__(self, width, height):
        self.width, self.height = width, height
        self.boxes, self.lines = [], []

    def box(self, maxclass, x, y, w, h, text=None, pres=None, **attrs):
        """Adds a box. @param pres: presentation rect, or None to keep it out of the device view. @return its id."""
        bid = f"obj-{len(self.boxes) + 1}"
        b = {"id": bid, "maxclass": maxclass, "patching_rect": [x, y, w, h]}
        if text is not None:
            b["text"] = text
        if pres:
            b["presentation"] = 1
            b["presentation_rect"] = list(pres)
        b.update(attrs)
        self.boxes.append({"box": b})
        return bid

    def obj(self, text, x, y, nin, nout, outlettype=None, w=None):
        """A newobj box (an ordinary Max object written as text)."""
        return self.box("newobj", x, y, w or max(40, 7 * len(text)), 22, text, numinlets=nin, numoutlets=nout,
                        outlettype=outlettype if outlettype is not None else [""] * nout)

    def message(self, text, x, y):
        return self.box("message", x, y, max(30, 7 * len(text)), 22, text, numinlets=2, numoutlets=1, outlettype=[""])

    def line(self, src, dst, outlet=0, inlet=0):
        self.lines.append({"patchline": {"source": [src, outlet], "destination": [dst, inlet]}})

    def subpatcher(self, name, inner, x, y, nin, nout):
        """A [p name] box holding another Patch; its window opens at inner's size, in presentation. @return its id."""
        return self.box("newobj", x, y, max(60, 7 * len(name) + 20), 22, f"p {name}", numinlets=nin, numoutlets=nout,
                        outlettype=[""] * nout, patcher=inner.patcher(window=True))

    def patcher(self, window=False, description=""):
        """The patcher dictionary. window=True: a subpatcher window (no toolbar), else the device itself."""
        d = {"fileversion": 1,
             "appversion": {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1},
             "classnamespace": "box", "openinpresentation": 1,
             "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial",
             "boxes": self.boxes, "lines": self.lines, "dependency_cache": [], "autosave": 0}
        if window:
            d.update({"rect": [120.0, 120.0, 120.0 + self.width, 120.0 + self.height], "toolbarvisible": 0})
        else:
            d.update({"rect": [80.0, 80.0, 1600.0, 900.0],
                      "openrect": [0.0, 0.0, float(self.width), float(self.height)],
                      "devicewidth": float(self.width), "description": description})
        return d

    def save(self, folder, name, description):
        """Writes <name>.maxpat and <name>.amxd into folder. @return the .amxd path."""
        text = json.dumps({"patcher": self.patcher(description=description)}, indent=1)
        with open(os.path.join(folder, f"{name}.maxpat"), "w") as f:
            f.write(text)
        body = text.encode()
        amxd = (b"ampf" + struct.pack("<I", 4) + b"mmmm" + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0)
                + b"ptch" + struct.pack("<I", len(body)) + body)
        path = os.path.join(folder, f"{name}.amxd")
        with open(path, "wb") as f:
            f.write(amxd)
        return path


def param(short, long, ptype, enum=None, initial=None, lo=None, hi=None, invisible=0):
    """saved_attribute_attributes for a Live parameter. ptype 1 = int, 2 = enum. invisible 1 = stored only."""
    v = {"parameter_shortname": short, "parameter_longname": long, "parameter_type": ptype,
         "parameter_invisible": invisible}
    if enum is not None:
        v["parameter_enum"] = enum
    if lo is not None:
        v.update({"parameter_mmin": lo, "parameter_mmax": hi, "parameter_unitstyle": 0})
    if initial is not None:
        v["parameter_initial_enable"] = 1
        v["parameter_initial"] = [initial]
    return {"valueof": v}


def join_scripts(out_path, *names):
    """Concatenates device/js/<names> into one ASCII script (Max's JS engine reads files as Latin-1)."""
    parts = [open(os.path.join(JS, n), encoding="utf-8").read() for n in names]
    text = "\n".join(parts)
    with open(out_path, "w", encoding="ascii") as f:
        f.write(text.encode("ascii", "backslashreplace").decode("ascii").replace("\\x", "\\u00"))
