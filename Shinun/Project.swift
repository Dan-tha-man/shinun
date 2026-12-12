import ProjectDescription
import ProjectDescriptionHelpers

// Keep these flags on both the app and its hosted tests: Swift's dependency
// scanner needs the C++ flag as well as the build setting for CHoshiDicts.
let cxxSettings: SettingsDictionary = [
    "SWIFT_CXX_INTEROPERABILITY_MODE": "default",
    "CLANG_CXX_LANGUAGE_STANDARD": "c++20",
    "CLANG_CXX_LIBRARY": "libc++",
    "OTHER_SWIFT_FLAGS": "$(inherited) -cxx-interoperability-mode=default",
]

let project = Project(
    name: "Shinun",
    options: .options(
        automaticSchemesOptions: .disabled,
        disableSynthesizedResourceAccessors: true
    ),
    settings: ShinunModule.settings,
    targets: [
        .target(
            name: "Shinun",
            destinations: .iOS,
            product: .app,
            bundleId: "com.danny.shinun",
            deploymentTargets: .iOS("18.0"),
            infoPlist: .file(path: "Info.plist"),
            sources: [.glob("Sources/**", excluding: ["Sources/Widgets/**", "Sources/Watch/**"])],
            resources: [
                "Resources/Assets.xcassets",
                "Resources/PrivacyInfo.xcprivacy",
                "Resources/AppIcons/**",
                .folderReference(path: "Resources/mathjax"),
                .folderReference(path: "Resources/Review"),
                .folderReference(path: "Resources/Fonts"),
                .folderReference(path: "Resources/EPUBReader"),
            ],
            entitlements: .file(path: "Shinun.entitlements"),
            dependencies: [
                .project(target: "RootFeature", path: .relativeToRoot("ShinunFeatures")),
                .project(target: "IntentsFeature", path: .relativeToRoot("ShinunFeatures")),
                .sdk(name: "WidgetKit", type: .framework),
                .target(name: "ShinunWidget"),
            ],
            settings: .settings(base: cxxSettings.merging([
                "DEVELOPMENT_TEAM": "QU5T5GYSGM",
                "CODE_SIGN_STYLE": "Automatic",
                "ASSETCATALOG_COMPILER_APPICON_NAME": "Shinun",
            ]) { _, value in value })
        ),
        .target(
            name: "ShinunWidget",
            destinations: .iOS,
            product: .appExtension,
            bundleId: "com.danny.shinun.widget",
            deploymentTargets: .iOS("18.0"),
            infoPlist: .file(path: "Sources/Widgets/Info.plist"),
            sources: ["Sources/Widgets/**"],
            resources: ["Resources/PrivacyInfo.xcprivacy"],
            entitlements: .file(path: "ShinunWidget.entitlements"),
            dependencies: [
                .project(target: "WidgetFeature", path: .relativeToRoot("ShinunFeatures")),
                .sdk(name: "WidgetKit", type: .framework),
                .sdk(name: "SwiftUI", type: .framework),
            ],
            settings: .settings(base: ["DEVELOPMENT_TEAM": "QU5T5GYSGM", "CODE_SIGN_STYLE": "Automatic"])
        ),
        .target(
            name: "ShinunWatchApp",
            destinations: [.appleWatch],
            product: .app,
            bundleId: "com.danny.shinun.watch",
            deploymentTargets: .watchOS("11.0"),
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "Shinun",
                "CFBundleShortVersionString": "$(MARKETING_VERSION)",
                "CFBundleVersion": "$(CURRENT_PROJECT_VERSION)",
                "WKCompanionAppBundleIdentifier": "com.danny.shinun",
            ]),
            sources: ["Sources/Watch/**"],
            resources: ["Resources/PrivacyInfo.xcprivacy", "Resources/AppIcons/**"],
            dependencies: [
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiSync", path: .relativeToRoot(".")),
                .project(target: "AnkiBackend", path: .relativeToRoot(".")),
                .project(target: "ShinunCardWeb", path: .relativeToRoot(".")),
                .project(target: "AppCore", path: .relativeToRoot("ShinunFeatures")),
                .project(target: "StatsCharts", path: .relativeToRoot("ShinunFeatures")),
                .project(target: "ReviewCore", path: .relativeToRoot("ShinunFeatures")),
                .project(target: "WatchFeature", path: .relativeToRoot("ShinunFeatures")),
                .external(name: "SwiftNavigation"),
                .external(name: "Sharing"),
            ],
            settings: .settings(base: [
                "ASSETCATALOG_COMPILER_APPICON_NAME": "Shinun",
                "SKIP_INSTALL": "YES",
            ])
        ),
        .target(
            name: "ShinunTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.danny.shinunTests",
            deploymentTargets: .iOS("18.0"),
            sources: ["Tests/ShinunTests/**"],
            resources: ["Tests/ShinunTests/*.mp3", "Tests/ShinunTests/*.zip"],
            dependencies: [.target(name: "Shinun")],
            settings: .settings(base: cxxSettings)
        ),
        .target(
            name: "ShinunUITests",
            destinations: .iOS,
            product: .uiTests,
            bundleId: "com.danny.shinunUITests",
            deploymentTargets: .iOS("18.0"),
            sources: ["Tests/ShinunUITests/**"],
            dependencies: [.target(name: "Shinun")]
        ),
    ],
    schemes: [
        .scheme(
            name: "ShinunWatchApp",
            buildAction: .buildAction(targets: ["ShinunWatchApp"]),
            runAction: .runAction(configuration: .debug),
            archiveAction: .archiveAction(configuration: .release),
            profileAction: .profileAction(configuration: .release),
            analyzeAction: .analyzeAction(configuration: .debug)
        ),
    ],
    resourceSynthesizers: []
)
