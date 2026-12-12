import ProjectDescription
import ProjectDescriptionHelpers

let project = ShinunModule.project(
    "AnkiBridge",
    targets: [
        ShinunModule.target(
            "AnkiProto",
            package: "AnkiBridge",
            dependencies: [
                .external(name: "SwiftProtobuf"),
            ],
            watchOS: true,
            unsafeBoundary: true
        ),
        ShinunModule.target(
            "AnkiBackend",
            package: "AnkiBridge",
            dependencies: [
                .xcframework(path: .relativeToRoot("AnkiRustLib.xcframework")),
                .target(name: "AnkiProto"),
                .external(name: "Dependencies"),
                .external(name: "DependenciesMacros"),
            ],
            watchOS: true,
            unsafeBoundary: true
        ),
        ShinunModule.target(
            "AnkiProtoBridge",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiKit"),
                .target(name: "AnkiBackend"),
                .target(name: "AnkiProto"),
                .external(name: "SwiftProtobuf"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "AnkiProtoBridgeTests",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiProtoBridge"),
                .target(name: "AnkiProto"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "AnkiKit",
            package: "AnkiBridge",
            watchOS: true
        ),
        ShinunModule.target(
            "AnkiServices",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiKit"),
                .target(name: "AnkiBackend"),
                .target(name: "AnkiProtoBridge"),
                .target(name: "AnkiSync"),
                .external(name: "SwiftProtobuf"),
                .external(name: "Dependencies"),
                .external(name: "DependenciesMacros"),
                .external(name: "Logging"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "AnkiClients",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiKit"),
                .target(name: "AnkiBackend"),
                .target(name: "AnkiServices"),
                .target(name: "AnkiSync"),
                .project(target: "Reader", path: .relativeToRoot("ShinunReader")),
                .project(target: "ReaderEPUB", path: .relativeToRoot("ShinunReader")),
                .external(name: "Dependencies"),
                .external(name: "DependenciesMacros"),
                .external(name: "Logging"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "AnkiSync",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiKit"),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "ShinunCardWeb",
            package: "AnkiBridge",
            watchOS: true
        ),
        ShinunModule.target(
            "ShinunCardWebTests",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "ShinunCardWeb"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "AnkiSyncTests",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiSync"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "AnkiKitTests",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiKit"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "AnkiServicesTests",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiServices"),
                .target(name: "AnkiBackend"),
                .target(name: "AnkiProtoBridge"),
                .target(name: "AnkiKit"),
                .external(name: "Dependencies"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "AnkiClientsTests",
            package: "AnkiBridge",
            dependencies: [
                .target(name: "AnkiClients"),
                .target(name: "AnkiKit"),
                .project(target: "Reader", path: .relativeToRoot("ShinunReader")),
            ],
            tests: true
        ),
    ]
)
