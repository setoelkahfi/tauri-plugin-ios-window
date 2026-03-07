import ProjectDescription

let project = Project(
    name: "tauri-app",
    settings: .settings(
        base: [
            "DEVELOPMENT_TEAM": "NADBSNEZWH",
            "PRODUCT_NAME": "tauri-app",
            "PRODUCT_BUNDLE_IDENTIFIER": "com.tauri.dev",
        ]
    ),
    targets: [
        // MARK: - iOS target (mirrors Tauri-generated project.yml)
        .target(
            name: "tauri-app_iOS",
            destinations: .iOS,
            product: .app,
            bundleId: "com.tauri.dev",
            deploymentTargets: .iOS("14.0"),
            infoPlist: .file(path: "tauri-app_iOS/Info.plist"),
            sources: [
                "Sources/**",
                "tauri-app_iOS/**",
            ],
            resources: [
                "Assets.xcassets",
                "LaunchScreen.storyboard",
                .folderReference(path: "assets"),
            ],
            entitlements: .file(path: "tauri-app_iOS/tauri-app_iOS.entitlements"),
            scripts: [
                .pre(
                    script: """
                        cargo tauri ios xcode-script -v \
                            --platform ${PLATFORM_DISPLAY_NAME:?} \
                            --sdk-root ${SDKROOT:?} \
                            --framework-search-paths "${FRAMEWORK_SEARCH_PATHS:?}" \
                            --header-search-paths "${HEADER_SEARCH_PATHS:?}" \
                            --gcc-preprocessor-definitions "${GCC_PREPROCESSOR_DEFINITIONS:-}" \
                            --configuration ${CONFIGURATION:?} \
                            ${FORCE_COLOR} ${ARCHS:?}
                        """,
                    name: "Build Rust Code",
                    outputPaths: [
                        "$(SRCROOT)/Externals/x86_64/${CONFIGURATION}/libapp.a",
                        "$(SRCROOT)/Externals/arm64/${CONFIGURATION}/libapp.a",
                    ],
                    basedOnDependencyAnalysis: false
                )
            ],
            dependencies: [
                .target(name: "tauri-app_watchOS"),
                .sdk(name: "CoreGraphics", type: .framework),
                .sdk(name: "Metal", type: .framework),
                .sdk(name: "MetalKit", type: .framework),
                .sdk(name: "QuartzCore", type: .framework),
                .sdk(name: "Security", type: .framework),
                .sdk(name: "UIKit", type: .framework),
                .sdk(name: "WebKit", type: .framework),
            ],
            settings: .settings(
                base: [
                    "ENABLE_BITCODE": "NO",
                    "ARCHS": "arm64",
                    "VALID_ARCHS": "arm64",
                    "ALWAYS_EMBED_SWIFT_STANDARD_LIBRARIES": "YES",
                    "LIBRARY_SEARCH_PATHS[arch=arm64]": [
                        "$(inherited)",
                        "$(PROJECT_DIR)/Externals/arm64/$(CONFIGURATION)",
                        "$(SDKROOT)/usr/lib/swift",
                        "$(TOOLCHAIN_DIR)/usr/lib/swift/$(PLATFORM_NAME)",
                        "$(TOOLCHAIN_DIR)/usr/lib/swift-5.0/$(PLATFORM_NAME)",
                    ],
                    "LIBRARY_SEARCH_PATHS[arch=x86_64]": [
                        "$(inherited)",
                        "$(PROJECT_DIR)/Externals/x86_64/$(CONFIGURATION)",
                        "$(SDKROOT)/usr/lib/swift",
                        "$(TOOLCHAIN_DIR)/usr/lib/swift/$(PLATFORM_NAME)",
                        "$(TOOLCHAIN_DIR)/usr/lib/swift-5.0/$(PLATFORM_NAME)",
                    ],
                    "EXCLUDED_ARCHS[sdk=iphoneos*]": "x86_64",
                    "OTHER_LDFLAGS": [
                        "$(inherited)",
                        "-lapp",
                    ],
                ]
            )
        ),

        // MARK: - tvOS placeholder target (no WebView on tvOS — native UI only)
        .target(
            name: "tauri-app_tvOS",
            destinations: [.appleTv],
            product: .app,
            bundleId: "com.tauri.dev.tvos",
            deploymentTargets: .tvOS("14.0"),
            infoPlist: .file(path: "tauri-app_tvOS/Info.plist"),
            sources: [
                "tauri-app_tvOS/**"
            ],
            resources: [
                "Assets.xcassets"
            ],
            dependencies: [
                .sdk(name: "UIKit", type: .framework)
            ],
            settings: .settings(
                base: [
                    "ENABLE_BITCODE": "NO",
                    "ARCHS": "arm64",
                ]
            )
        ),

        // MARK: - watchOS app (embedded in iOS host, standalone SwiftUI — no WebView)
        .target(
            name: "tauri-app_watchOS",
            destinations: [.appleWatch],
            product: .app,
            bundleId: "com.tauri.dev.watchos",
            deploymentTargets: .watchOS("7.0"),
            infoPlist: .file(path: "tauri-app_watchOS/Info.plist"),
            sources: [
                "tauri-app_watchOS/**"
            ],
            resources: [
                "tauri-app_watchOS/Assets.xcassets"
            ],
            dependencies: [],
            settings: .settings(
                base: [
                    "ENABLE_BITCODE": "NO",
                    "SKIP_INSTALL": "NO",
                    "SUPPORTS_MACCATALYST": "NO",
                    "ASSETCATALOG_COMPILER_APPICON_NAME": "AppIcon",
                    "SUPPORTED_PLATFORMS": "watchos watchsimulator",
                    "WATCHOS_DEPLOYMENT_TARGET": "7.0",
                ]
            )
        ),

        // MARK: - visionOS app (standalone, SwiftUI only — no WebView on visionOS)
        .target(
            name: "tauri-app_visionOS",
            destinations: [.appleVision],
            product: .app,
            bundleId: "com.tauri.dev.visionos",
            deploymentTargets: .visionOS("1.0"),
            infoPlist: .file(path: "tauri-app_visionOS/Info.plist"),
            sources: [
                "tauri-app_visionOS/**"
            ],
            resources: [
                "Assets.xcassets"
            ],
            dependencies: [],
            settings: .settings(
                base: [
                    "ENABLE_BITCODE": "NO",
                    "ARCHS": "arm64",
                ]
            )
        ),
    ],
    schemes: [
        .scheme(
            name: "tauri-app_iOS",
            buildAction: .buildAction(targets: ["tauri-app_iOS"]),
            runAction: .runAction(configuration: .debug),
            archiveAction: .archiveAction(configuration: .release),
            profileAction: .profileAction(configuration: .release),
            analyzeAction: .analyzeAction(configuration: .debug)
        ),
        .scheme(
            name: "tauri-app_tvOS",
            buildAction: .buildAction(targets: ["tauri-app_tvOS"]),
            runAction: .runAction(configuration: .debug),
            archiveAction: .archiveAction(configuration: .release),
            profileAction: .profileAction(configuration: .release),
            analyzeAction: .analyzeAction(configuration: .debug)
        ),
        .scheme(
            name: "tauri-app_visionOS",
            buildAction: .buildAction(targets: ["tauri-app_visionOS"]),
            runAction: .runAction(configuration: .debug),
            archiveAction: .archiveAction(configuration: .release),
            profileAction: .profileAction(configuration: .release),
            analyzeAction: .analyzeAction(configuration: .debug)
        ),
    ]
)
