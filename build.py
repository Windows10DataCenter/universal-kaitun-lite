#!/usr/bin/env python3
"""Bundle src/*.lua + data/*.json into dist/kaitun.lua (one file, data embedded as offline fallback)."""
import glob, json, os
root = os.path.dirname(os.path.abspath(__file__))
VERSION = open(os.path.join(root, "VERSION")).read().strip()
out = [f"-- Kaitun Lite {VERSION} (built by build.py; edit src/*.lua, not this file)\nlocal KT = {{}}\nKT.version = \"{VERSION}\"\nKT.embedded = {{}}\n"]
for f in sorted(glob.glob(os.path.join(root, "data", "*.json"))):
    name = os.path.basename(f)[:-5]
    txt = json.dumps(json.load(open(f)), separators=(",", ":"))
    assert "]==]" not in txt
    out.append(f"KT.embedded.{name} = [==[{txt}]==]\n")
for f in sorted(glob.glob(os.path.join(root, "src", "*.lua"))):
    out.append(f"\ndo -- {os.path.basename(f)}\n{open(f).read()}\nend\n")
os.makedirs(os.path.join(root, "dist"), exist_ok=True)
p = os.path.join(root, "dist", "kaitun.lua")
open(p, "w").write("".join(out))
print("built", p, os.path.getsize(p), "bytes")
