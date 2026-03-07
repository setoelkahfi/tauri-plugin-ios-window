#!/usr/bin/env bash
# =============================================================================
# apple/bootstrap.sh
#
# Overlays hand-authored Apple platform files into gen/apple/ after Tauri
# regenerates its iOS scaffold.
#
# This makes the workflow idempotent:
#   rm -rf src-tauri/gen/apple
#   cargo tauri ios init
#   ./src-tauri/apple/bootstrap.sh
#
# The apple/ directory lives outside the Tauri blast radius (gen/apple/)
# so it survives any scaffold regeneration.
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_TAURI="$(cd "$SCRIPT_DIR/.." && pwd)"
APPLE="$SRC_TAURI/gen/apple"

if [ ! -d "$APPLE" ]; then
  echo "❌  $APPLE does not exist."
  echo "    Run 'cargo tauri ios init' first, then re-run this script."
  exit 1
fi

echo "▶  Overlaying native tooling into gen/apple …"

# Tuist project manifest & config
cp "$SCRIPT_DIR/Project.swift" "$APPLE/Project.swift"
cp "$SCRIPT_DIR/Tuist.swift"   "$APPLE/Tuist.swift"
cp "$SCRIPT_DIR/mise.toml"     "$APPLE/mise.toml"
cp "$SCRIPT_DIR/README.md"     "$APPLE/README.md"

# .gitignore (stored as apple.gitignore to avoid being invisible in editors)
cp "$SCRIPT_DIR/apple.gitignore" "$APPLE/.gitignore"

# tvOS target
mkdir -p "$APPLE/tauri-app_tvOS"
cp -R "$SCRIPT_DIR/tauri-app_tvOS/." "$APPLE/tauri-app_tvOS/"

# watchOS target (includes its own Assets.xcassets)
mkdir -p "$APPLE/tauri-app_watchOS"
cp -R "$SCRIPT_DIR/tauri-app_watchOS/." "$APPLE/tauri-app_watchOS/"

# visionOS target
mkdir -p "$APPLE/tauri-app_visionOS"
cp -R "$SCRIPT_DIR/tauri-app_visionOS/." "$APPLE/tauri-app_visionOS/"

echo "✅  Apple platform overlay applied."
echo ""
echo "   Next steps:"
echo "     mise install              # install pinned tuist"
echo "     tuist generate --no-open  # (re)generate Xcode project"
echo ""
