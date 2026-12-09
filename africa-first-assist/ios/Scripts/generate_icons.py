#!/usr/bin/env python3
"""Génère DesignSystem/Tokens/AFAIcon.swift à partir de la police Material Symbols Rounded.
Usage : python3 -I Scripts/generate_icons.py AFA/Resources/Fonts/MaterialSymbolsRounded.ttf > AFA/DesignSystem/Tokens/AFAIcon.swift
Ajouter un nom dans ICONS puis relancer. Les icônes de FLIPS se retournent en arabe.
"""
import sys
from fontTools.ttLib import TTFont

ICONS = [
    "home", "receipt_long", "assignment", "support", "account_circle", "campaign", "help",
    "chevron_right", "chevron_left", "arrow_back", "arrow_forward", "close", "info", "priority_high",
    "content_copy", "call", "phone_callback", "chat", "auto_awesome", "add", "history", "edit_note",
    "wifi_off", "my_location", "car_crash", "car_repair", "local_shipping", "sick",
    "personal_injury", "local_hospital", "luggage", "badge", "flight_land", "check_circle", "check",
    "schedule", "upload_file", "photo_camera", "picture_as_pdf", "search", "language", "notifications",
    "dark_mode", "light_mode", "contrast", "verified_user", "group", "description", "download",
    "send", "refresh", "restart_alt", "share_location", "link_off", "sms", "expand_more", "expand_less",
    "calendar_today", "payments", "support_agent", "local_police", "emergency", "travel_explore",
    "settings", "hourglass_top", "person", "edit", "lock", "spa", "flight", "directions_car",
    "health_and_safety", "public", "mail", "image", "pin_drop", "block", "favorite",
]
FLIPS = {"chevron_right", "chevron_left", "arrow_back", "arrow_forward", "send", "edit_note", "receipt_long", "assignment"}
# receipt_long, assignment et edit_note ont des lignes de texte : retournées pour suivre le sens de lecture.

KEYWORDS = {"public", "private", "internal", "default", "case", "return", "class", "import", "repeat", "lock"}

def camel(n):
    p = n.split("_")
    c = p[0] + "".join(x.capitalize() for x in p[1:])
    return f"`{c}`" if c in KEYWORDS else c

font = TTFont(sys.argv[1])
cmap = font.getBestCmap()
rev = {}
for cp, g in cmap.items():
    if cp >= 0xE000:
        rev.setdefault(g, cp)
missing = [i for i in ICONS if i not in rev]
if missing:
    sys.exit("Icônes absentes de la police : " + ", ".join(missing))

out = []
out.append("// Fichier généré par Scripts/generate_icons.py. Ne pas modifier à la main.")
out.append("// Material Symbols Rounded, poids 400 (Apache 2.0).")
out.append("")
out.append("enum AFAIcon: String, CaseIterable, Sendable {")
for i in ICONS:
    out.append(f"    case {camel(i)} = \"{i}\"")
out.append("")
out.append("    /// Le caractère de la police (zone d'usage privé Unicode).")
out.append("    var glyph: String {")
out.append("        switch self {")
for i in ICONS:
    out.append(f"        case .{camel(i).strip('`')}: return \"\\u{{{rev[i]:04X}}}\"")
out.append("        }")
out.append("    }")
out.append("")
out.append("    /// Vrai pour les icônes directionnelles, retournées en arabe (droite à gauche).")
out.append("    var flipsInRightToLeft: Bool {")
out.append("        switch self {")
out.append("        case " + ", ".join("." + camel(i) for i in ICONS if i in FLIPS) + ": return true")
out.append("        default: return false")
out.append("        }")
out.append("    }")
out.append("}")
print("\n".join(out))
