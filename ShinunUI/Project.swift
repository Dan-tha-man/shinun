import ProjectDescription
import ProjectDescriptionHelpers

let project = ShinunModule.project(
    "ShinunUI",
    targets: [
        ShinunModule.target(
            "Theme",
            package: "ShinunUI",
            resources: [
                .glob(pattern: .relativeToManifest("Sources/Theme/Resources/**")),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "ThemeTests",
            package: "ShinunUI",
            dependencies: [
                .target(name: "Theme"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "UI",
            package: "ShinunUI",
            dependencies: [
                .target(name: "Theme"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "UITests",
            package: "ShinunUI",
            dependencies: [
                .target(name: "UI"),
            ],
            tests: true
        ),
    ]
)
