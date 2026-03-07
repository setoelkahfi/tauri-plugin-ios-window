# Tauri + Tuist — iOS / tvOS / watchOS / visionOS project

`Project.swift` is the single source of truth for the Xcode project.
There is no Makefile. Use Tuist directly.

## Prerequisites

Install [mise](https://mise.jdx.dev/) then activate the pinned Tuist version:

```sh
mise install          # reads mise.toml → installs tuist 4.150.0
eval "$(mise activate bash)"   # or zsh/fish
```

## Day-to-day commands

| What | Command |
|---|---|
| Generate the Xcode project (headless) | `tuist generate --no-open` |
| Generate **and** open Xcode | `tuist generate` |
| Clean generated artifacts | `tuist clean` |
| Edit Project.swift in Xcode | `tuist edit` |

## Building

After `tuist generate`, build through Xcode or the command line:

```sh
# iOS (simulator)
xcodebuild \
  -workspace tauri-app.xcworkspace \
  -scheme tauri-app_iOS \
  -destination "generic/platform=iOS Simulator" \
  -configuration Debug \
  build

# tvOS (simulator)
xcodebuild \
  -workspace tauri-app.xcworkspace \
  -scheme tauri-app_tvOS \
  -destination "generic/platform=tvOS Simulator" \
  -configuration Debug \
  build

# watchOS (simulator)
xcodebuild \
  -workspace tauri-app.xcworkspace \
  -scheme tauri-app_watchOS \
  -destination "generic/platform=watchOS Simulator" \
  -configuration Debug \
  build

# visionOS (simulator)
xcodebuild \
  -workspace tauri-app.xcworkspace \
  -scheme tauri-app_visionOS \
  -destination "generic/platform=visionOS Simulator" \
  -configuration Debug \
  build
```

## After `cargo tauri ios init`

Tauri regenerates `project.yml` (XcodeGen format) but does **not** touch
`Project.swift`. Since Tuist is the source of truth, just re-run:

```sh
tuist generate --no-open
```

If Tauri added new source files or frameworks in `project.yml`, port those
changes to `Project.swift` first, then generate.

## Full reset

```sh
cd ../../              # back to src-tauri
cargo tauri ios init   # re-scaffold project.yml
cd gen/apple
tuist generate --no-open
```

## What gets generated (git-ignored)

| Path | Created by |
|---|---|
| `project.yml` | `cargo tauri ios init` |
| `*.xcodeproj/` | `tuist generate` |
| `*.xcworkspace/` | `tuist generate` |
| `Derived/` | `tuist generate` |
| `Externals/` | Rust build (`cargo tauri ios xcode-script`) |
| `build/` | Xcode |