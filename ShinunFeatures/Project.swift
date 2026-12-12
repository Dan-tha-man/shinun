import ProjectDescription
import ProjectDescriptionHelpers

let project = ShinunModule.project(
    "ShinunFeatures",
    targets: [
        ShinunModule.target(
            "AppCore",
            package: "ShinunFeatures",
            dependencies: [
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .external(name: "Sharing"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "AppCoreTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "AppShared",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
                .project(target: "ShinunCardWeb", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "DependenciesMacros"),
            ]
        ),
        ShinunModule.target(
            "AppSharedTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppShared"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "StatsCharts",
            package: "ShinunFeatures",
            dependencies: [
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "TemplatesFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "Sharing"),
                .external(name: "SwiftUINavigation"),
                .external(name: "CasePaths"),
            ]
        ),
        ShinunModule.target(
            "StatsFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "StatsCharts"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
            ]
        ),
        ShinunModule.target(
            "DecksFeatureTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "DecksFeature"),
                .target(name: "AppShared"),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .external(name: "Dependencies"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "StatsFeatureTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "StatsFeature"),
                .target(name: "StatsCharts"),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .external(name: "Dependencies"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "BrowseFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppShared"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "SwiftUINavigation"),
                .external(name: "CasePaths"),
            ]
        ),
        ShinunModule.target(
            "BrowseFeatureTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "BrowseFeature"),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
            ],
            tests: true
        ),
        ShinunModule.target(
            "ReviewCore",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
                .project(target: "ShinunCardWeb", path: .relativeToRoot(".")),
                .external(name: "Dependencies"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "DecksFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .target(name: "BrowseFeature"),
                .target(name: "ReviewFeature"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "SwiftUINavigation"),
                .external(name: "CasePaths"),
            ]
        ),
        ShinunModule.target(
            "ReviewFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .target(name: "ReviewCore"),
                .target(name: "BrowseFeature"),
                .target(name: "TemplatesFeature"),
                .project(target: "Reader", path: .relativeToRoot("ShinunReader")),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "ShinunCardWeb", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "Sharing"),
                .external(name: "SwiftUINavigation"),
                .external(name: "CasePaths"),
            ]
        ),
        ShinunModule.target(
            "ReaderFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .target(name: "BrowseFeature"),
                .project(target: "Reader", path: .relativeToRoot("ShinunReader")),
                .project(target: "ReaderDictionary", path: .relativeToRoot("ShinunReader")),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "Sharing"),
            ],
            cxx: true
        ),
        ShinunModule.target(
            "SyncFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiSync", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "Sharing"),
            ]
        ),
        ShinunModule.target(
            "SyncFeatureTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "SyncFeature"),
                .target(name: "AppCore"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .external(name: "Sharing"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "WidgetFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
            ]
        ),
        ShinunModule.target(
            "WidgetFeatureTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "WidgetFeature"),
                .target(name: "AppCore"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "SettingsFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .target(name: "ReviewCore"),
                .target(name: "BrowseFeature"),
                .target(name: "ReviewFeature"),
                .target(name: "SyncFeature"),
                .target(name: "TemplatesFeature"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiBackend", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
                .project(target: "AnkiSync", path: .relativeToRoot(".")),
                .project(target: "ShinunCardWeb", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "Sharing"),
                .external(name: "SwiftNavigation"),
                .external(name: "SwiftUINavigation"),
                .external(name: "CasePaths"),
            ]
        ),
        ShinunModule.target(
            "SettingsFeatureTests",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "SettingsFeature"),
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiServices", path: .relativeToRoot(".")),
                .external(name: "Dependencies"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "WatchFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "StatsCharts"),
                .target(name: "ReviewCore"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiBackend", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiSync", path: .relativeToRoot(".")),
                .project(target: "ShinunCardWeb", path: .relativeToRoot(".")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "IntentsFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .external(name: "Dependencies"),
            ]
        ),
        ShinunModule.target(
            "RootFeature",
            package: "ShinunFeatures",
            dependencies: [
                .target(name: "AppCore"),
                .target(name: "AppShared"),
                .target(name: "DecksFeature"),
                .target(name: "ReaderFeature"),
                .target(name: "ReviewFeature"),
                .target(name: "SettingsFeature"),
                .target(name: "StatsFeature"),
                .target(name: "SyncFeature"),
                .project(target: "AnkiKit", path: .relativeToRoot(".")),
                .project(target: "AnkiBackend", path: .relativeToRoot(".")),
                .project(target: "AnkiClients", path: .relativeToRoot(".")),
                .project(target: "AnkiSync", path: .relativeToRoot(".")),
                .project(target: "Reader", path: .relativeToRoot("ShinunReader")),
                .project(target: "Theme", path: .relativeToRoot("ShinunUI")),
                .project(target: "UI", path: .relativeToRoot("ShinunUI")),
                .external(name: "Dependencies"),
                .external(name: "Sharing"),
            ],
            cxx: true
        ),
    ]
)
