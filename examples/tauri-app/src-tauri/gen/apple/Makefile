# =============================================================================
# gen/apple/Makefile
#
# Bridges the Tauri code-generation lifecycle with Tuist project generation.
#
# WHY THIS FILE EXISTS
# --------------------
# `cargo tauri ios init` regenerates project.yml (XcodeGen format) but does
# NOT touch Project.swift (our Tuist manifest). We use Tuist as the single
# source of truth for the Xcode project, so every time Tauri regenerates the
# scaffold we must follow up with `tuist generate`.
#
# WORKFLOW
# --------
#   First-time setup or after pulling fresh:
#     make setup
#
#   After `cargo tauri ios init` (Tauri regenerated the scaffold):
#     make generate
#
#   Open Xcode to work on iOS or tvOS:
#     make open
#
#   Full reset (nuclear option — re-scaffolds Tauri then regenerates Tuist):
#     make reset
# =============================================================================

# Resolve the src-tauri root regardless of where make is invoked from.
# This file lives at src-tauri/gen/apple/Makefile.
SRC_TAURI := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))../..)

# Workspace root (two levels above src-tauri)
APP_ROOT := $(abspath $(SRC_TAURI)/../..)

.DEFAULT_GOAL := help

# -----------------------------------------------------------------------------
# help — print usage
# -----------------------------------------------------------------------------
.PHONY: help
help:
	@echo ""
	@echo "  Tauri + Tuist iOS/tvOS project targets"
	@echo "  ======================================="
	@echo ""
	@echo "  make setup      — first-time: install tuist (via mise) then generate"
	@echo "  make generate   — run 'tuist generate' to rebuild the Xcode project"
	@echo "  make open       — generate then open the workspace in Xcode"
	@echo "  make ios        — generate then build the iOS target (simulator)"
	@echo "  make tvos       — generate then build the tvOS target (simulator)"
	@echo "  make clean      — remove Xcode-derived data for this project"
	@echo "  make reset      — re-scaffold via Tauri then re-generate via Tuist"
	@echo "  make lint       — run tuist lint on Project.swift"
	@echo ""
	@echo "  Advanced:"
	@echo "  make tauri-init — run 'cargo tauri ios init' (re-generates project.yml)"
	@echo "                    NOTE: follow up with 'make generate'"
	@echo ""

# -----------------------------------------------------------------------------
# setup — install tooling (mise activates tuist) then generate the project
# -----------------------------------------------------------------------------
.PHONY: setup
setup: _require_mise _tuist_install generate
	@echo "✅  Setup complete. Run 'make open' to launch Xcode."

# -----------------------------------------------------------------------------
# generate — the core step: (re)build *.xcodeproj from Project.swift
#
# Called after:
#   • first checkout
#   • `cargo tauri ios init` (which only regenerates project.yml, not Project.swift)
#   • any edit to Project.swift
# -----------------------------------------------------------------------------
.PHONY: generate
generate: _require_tuist
	@echo "▶  tuist generate …"
	cd "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))" && tuist generate --no-open
	@echo "✅  Xcode project regenerated from Project.swift"

# -----------------------------------------------------------------------------
# open — generate the project then open the workspace in Xcode
# -----------------------------------------------------------------------------
.PHONY: open
open: _require_tuist
	@echo "▶  tuist generate + open …"
	cd "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))" && tuist generate

# -----------------------------------------------------------------------------
# ios — build the iOS target against the default simulator
# -----------------------------------------------------------------------------
.PHONY: ios
ios: generate
	@echo "▶  Building tauri-app_iOS (simulator) …"
	xcodebuild \
		-workspace "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))tauri-app.xcworkspace" \
		-scheme tauri-app_iOS \
		-destination "generic/platform=iOS Simulator" \
		-configuration Debug \
		build \
		| xcbeautify || xcodebuild \
			-workspace "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))tauri-app.xcworkspace" \
			-scheme tauri-app_iOS \
			-destination "generic/platform=iOS Simulator" \
			-configuration Debug \
			build

# -----------------------------------------------------------------------------
# tvos — build the tvOS target against the default simulator
# -----------------------------------------------------------------------------
.PHONY: tvos
tvos: generate
	@echo "▶  Building tauri-app_tvOS (simulator) …"
	xcodebuild \
		-workspace "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))tauri-app.xcworkspace" \
		-scheme tauri-app_tvOS \
		-destination "generic/platform=tvOS Simulator" \
		-configuration Debug \
		build \
		| xcbeautify || xcodebuild \
			-workspace "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))tauri-app.xcworkspace" \
			-scheme tauri-app_tvOS \
			-destination "generic/platform=tvOS Simulator" \
			-configuration Debug \
			build

# -----------------------------------------------------------------------------
# clean — wipe derived data for this workspace
# -----------------------------------------------------------------------------
.PHONY: clean
clean:
	@echo "▶  Cleaning Xcode derived data …"
	xcodebuild \
		-workspace "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))tauri-app.xcworkspace" \
		-scheme tauri-app_iOS \
		clean 2>/dev/null || true
	xcodebuild \
		-workspace "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))tauri-app.xcworkspace" \
		-scheme tauri-app_tvOS \
		clean 2>/dev/null || true
	@echo "✅  Clean complete."

# -----------------------------------------------------------------------------
# lint — validate Project.swift with tuist
# -----------------------------------------------------------------------------
.PHONY: lint
lint: _require_tuist
	@echo "▶  tuist lint …"
	cd "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))" && tuist lint project

# -----------------------------------------------------------------------------
# tauri-init — re-run Tauri's iOS scaffold (regenerates project.yml only)
#
# This intentionally does NOT call `make generate` automatically because
# you may want to inspect what Tauri changed in project.yml before letting
# Tuist regenerate the Xcode project. Run `make generate` when ready.
# -----------------------------------------------------------------------------
.PHONY: tauri-init
tauri-init:
	@echo "▶  cargo tauri ios init …"
	cd "$(SRC_TAURI)" && cargo tauri ios init
	@echo ""
	@echo "⚠️  project.yml has been regenerated by Tauri."
	@echo "   project.yml is intentionally git-ignored — Project.swift is the"
	@echo "   Xcode project source of truth. Run 'make generate' to rebuild"
	@echo "   the Xcode project from Project.swift."
	@echo ""

# -----------------------------------------------------------------------------
# reset — full nuclear reset: re-scaffold via Tauri, then regenerate via Tuist
# -----------------------------------------------------------------------------
.PHONY: reset
reset: tauri-init generate
	@echo "✅  Full reset complete."

# =============================================================================
# Private helpers
# =============================================================================

# Check mise is available (used to activate the pinned tuist version)
.PHONY: _require_mise
_require_mise:
	@command -v mise >/dev/null 2>&1 || { \
		echo "❌  mise not found. Install it from https://mise.jdx.dev/"; \
		exit 1; \
	}

# Install the pinned tuist version via mise (reads mise.toml)
.PHONY: _tuist_install
_tuist_install: _require_mise
	@echo "▶  Installing tuist (via mise) …"
	cd "$(dir $(abspath $(lastword $(MAKEFILE_LIST))))" && mise install

# Check tuist is available after mise activation
.PHONY: _require_tuist
_require_tuist:
	@command -v tuist >/dev/null 2>&1 || { \
		echo "❌  tuist not found."; \
		echo "    Run 'make setup' to install it, or activate mise in your shell:"; \
		echo "      eval \"\$$(mise activate \$$SHELL)\""; \
		echo "    then re-run this target."; \
		exit 1; \
	}
