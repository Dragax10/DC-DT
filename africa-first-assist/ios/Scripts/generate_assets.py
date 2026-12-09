#!/usr/bin/env python3
"""Génère AFA/Assets.xcassets : couleurs (clair + sombre), icônes 3D redimensionnées, AppIcon vide.
Usage : python3 -I Scripts/generate_assets.py <dossier icones-3d> AFA/Assets.xcassets
Les valeurs de couleur sont la source de vérité des tokens (voir README, section Couleurs).
"""
import json, os, sys, shutil
from PIL import Image

COLORS = {  # nom: (clair, sombre)
    "AFABackground": ("F5F6F8", "0D141C"),
    "AFASurface": ("FFFFFF", "18222D"),
    "AFASurfaceMuted": ("EEF0F3", "243140"),
    "AFATextPrimary": ("1E2A36", "F2F5F8"),
    "AFATextSecondary": ("55606C", "A7B2BE"),
    "AFABrand": ("0275C9", "0275C9"),
    "AFAAccent": ("0275C9", "4DB3E6"),
    "AFAAccentOnBackground": ("026FBE", "4DB3E6"),
    "AFANavy": ("1F4E80", "1F4E80"),
    "AFASOS": ("981222", "981222"),
    "AFASOSRing": ("FFFFFF", "E8ECF1"),
    "AFAStatusActive": ("1E9E6A", "3CC48D"),
    "AFAStatusExpired": ("6B7580", "8C96A1"),
    "AFAWarnText": ("8A5A00", "FFD27A"),
    "AFAWarnBackground": ("FFF4D6", "3A2E12"),
    "AFADivider": ("E6E8EC", "2A3644"),
}

def comp(h):
    return {"red": f"0x{h[0:2]}", "green": f"0x{h[2:4]}", "blue": f"0x{h[4:6]}", "alpha": "1.000"}

def write(path, obj):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        json.dump(obj, f, indent=2, ensure_ascii=False)
        f.write("\n")

src, dst = sys.argv[1], sys.argv[2]
if os.path.isdir(dst):
    shutil.rmtree(dst)
info = {"info": {"author": "xcode", "version": 1}}
write(f"{dst}/Contents.json", info)
write(f"{dst}/Colors/Contents.json", {**info, "properties": {"provides-namespace": False}})
for name, (light, dark) in COLORS.items():
    write(f"{dst}/Colors/{name}.colorset/Contents.json", {
        "colors": [
            {"idiom": "universal", "color": {"color-space": "srgb", "components": comp(light)}},
            {"idiom": "universal", "appearances": [{"appearance": "luminosity", "value": "dark"}],
             "color": {"color-space": "srgb", "components": comp(dark)}},
        ], **info})
write(f"{dst}/AccentColor.colorset/Contents.json", {
    "colors": [
        {"idiom": "universal", "color": {"color-space": "srgb", "components": comp("0275C9")}},
        {"idiom": "universal", "appearances": [{"appearance": "luminosity", "value": "dark"}],
         "color": {"color-space": "srgb", "components": comp("4DB3E6")}},
    ], **info})
write(f"{dst}/AppIcon.appiconset/Contents.json", {
    "images": [{"idiom": "universal", "platform": "ios", "size": "1024x1024"}], **info})

# Icônes 3D : 2048 px -> 480 px (@3x pour un affichage à 160 pt maximum).
write(f"{dst}/Icones3D/Contents.json", {**info, "properties": {"provides-namespace": False}})
for fn in sorted(os.listdir(src)):
    if not fn.endswith("-2048.png"):
        continue
    base = fn.replace("icone-3d-", "").replace("-2048.png", "")
    name = "Icone3D-" + base
    img = Image.open(os.path.join(src, fn)).convert("RGBA").resize((480, 480), Image.LANCZOS)
    os.makedirs(f"{dst}/Icones3D/{name}.imageset", exist_ok=True)
    img.save(f"{dst}/Icones3D/{name}.imageset/{name}.png", optimize=True)
    write(f"{dst}/Icones3D/{name}.imageset/Contents.json", {
        "images": [{"idiom": "universal", "filename": f"{name}.png", "scale": "3x"}],
        "properties": {"preserves-vector-representation": False}, **info})
    print(name)
