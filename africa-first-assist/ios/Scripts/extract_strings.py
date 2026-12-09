#!/usr/bin/env python3
"""Extrait les textes de l'interface des fichiers Swift et (re)génère AFA/Localizable.xcstrings.
Usage : python3 -I Scripts/extract_strings.py AFA Scripts/translations-ar.json AFA/Localizable.xcstrings
Les traductions arabes viennent de translations-ar.json. Une clé sans traduction reste « à traduire »
(état needs_review) et est listée à la fin. Xcode complète aussi le catalogue à la compilation.
"""
import json, os, re, sys

SKIP_LINE = re.compile(r'verbatim:|Image\(|Color\("|\.custom\(|UIColor\(named|identifier:|systemName|print\(|dateFormat|setLocalizedDateFormatFromTemplate|#Preview|accessibilityIdentifier|UIFont\(name|PhoneNumber\(display|id: "|Locale\(|static let (regular|medium|semiBold|bold|symbols)|"Icone3D|case \w+ = "|number: "|reference: "|ContractDocument\(id|Guarantee\(id|NewsItem\(id|attachableContracts\[|fileName = "')
STR = re.compile(r'"((?:[^"\\]|\\.)*)"')
INT_HINTS = ("count", "days", "step", "total", "Minutes", "amount")

def to_key(lit):
    out, i = "", 0
    while i < len(lit):
        if lit.startswith("\\(", i):
            depth, j = 1, i + 2
            while j < len(lit) and depth:
                if lit[j] == "(": depth += 1
                elif lit[j] == ")": depth -= 1
                j += 1
            expr = lit[i + 2:j - 1]
            out += "%lld" if expr.split(".")[-1].endswith(INT_HINTS) and not expr.startswith(("Text(", "AFAFormat")) else "%@"
            i = j
        elif lit.startswith('\\"', i):
            out += '"'; i += 2
        elif lit.startswith("\\u{", i):
            j = lit.index("}", i); out += chr(int(lit[i + 3:j], 16)); i = j + 1
        else:
            out += lit[i]; i += 1
    return out

NOT_UI = {"Youssef", "Bennani", "Youssef Bennani", "Salma Bennani", "Adam Bennani", "Africa First Assist",
          "Français", "العربية", "SOS"}

def looks_like_ui(s):
    if s in NOT_UI: return False
    if re.fullmatch(r'[a-z]*%(@|lld)( MAD)?', s): return False
    if len(s) < 2 or s.startswith(("Icone3D", "AFA", "Inter-", "http", "tel:", "b-", "g-", "d-", "n")) and not s[:1].isupper() and " " not in s:
        return False
    if re.fullmatch(r'[A-Z]{2,5}-[\d-]+', s): return False          # références, n° de contrat
    if re.fullmatch(r'[\d +]+', s): return False                     # téléphones
    if re.fullmatch(r'[a-z][A-Za-z0-9_]*', s): return False          # identifiants
    if s in {"SOS", "PDF", "MAD", "fr", "ar", "fr_MA", "ar_MA", "HH:mm", "dd/MM/yyyy", "dMMMMyyyy", "dMMM", "scroll", "bottom"}: return s == "PDF"
    return any(c.isalpha() for c in s)

def extract(root):
    keys = {}
    for dp, _, files in os.walk(root):
        for fn in sorted(files):
            if not fn.endswith(".swift") or fn in ("AFAIcon.swift",):
                continue
            path = os.path.join(dp, fn)
            in_preview = False
            for n, line in enumerate(open(path, encoding="utf-8"), 1):
                st = line.strip()
                if st.startswith("#Preview"): in_preview = True
                if in_preview: continue
                if st.startswith("//") or st.startswith("///"): continue
                if SKIP_LINE.search(line) and "title:" not in line and "relation:" not in line and "Text(" not in line:
                    continue
                for m in STR.finditer(line):
                    lit = m.group(1)
                    before = line[:m.start()]
                    if before.rstrip().endswith(("verbatim:", "Image(", "Color(", "named:", "identifier:")): continue
                    key = to_key(lit)
                    if looks_like_ui(key):
                        keys.setdefault(key, f"{os.path.relpath(path, root)}:{n}")
    return keys

root, tr_path, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
keys = extract(root)
tr = json.load(open(tr_path, encoding="utf-8")) if os.path.exists(tr_path) else {}
strings, missing = {}, []
for key in sorted(keys, key=str.lower):
    entry = {"extractionState": "manual", "localizations": {"fr": {"stringUnit": {"state": "translated", "value": key}}}}
    if key in tr and tr[key]:
        entry["localizations"]["ar"] = {"stringUnit": {"state": "translated", "value": tr[key]}}
    else:
        entry["localizations"]["ar"] = {"stringUnit": {"state": "needs_review", "value": key}}
        missing.append(key)
    strings[key] = entry
catalog = {"sourceLanguage": "fr", "strings": strings, "version": "1.0"}
with open(out_path, "w", encoding="utf-8") as f:
    json.dump(catalog, f, ensure_ascii=False, indent=2, sort_keys=False)
    f.write("\n")
if "--list" in sys.argv:
    for k in sorted(keys, key=str.lower):
        print(json.dumps(k, ensure_ascii=False))
print(f"{len(keys)} clés, {len(missing)} sans traduction arabe", file=sys.stderr)
for k in missing[:400]:
    print("  à traduire :", k, file=sys.stderr) if "--missing" in sys.argv else None
