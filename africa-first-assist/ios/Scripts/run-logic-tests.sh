#!/usr/bin/env bash
# Vérifie la logique de l'app (modèles, services simulés, déclaration) sans simulateur.
# Marche sur macOS (Xcode) et sur Linux (toolchain Swift 6). SwiftUI n'est pas compilé ici.
set -euo pipefail
cd "$(dirname "$0")/.."
OUT="${TMPDIR:-/tmp}/afa-logic-tests"
swiftc -swift-version 5 -o "$OUT" \
  AFA/Models/*.swift AFA/Mock/*.swift AFA/Services/*.swift \
  AFA/App/AppModel.swift AFA/Features/Declare/DeclarationModel.swift \
  AFA/DesignSystem/Tokens/AFAFormat.swift \
  Scripts/logic-tests/main.swift
"$OUT"
