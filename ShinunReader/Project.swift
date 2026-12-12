import ProjectDescription
import ProjectDescriptionHelpers

let project = ShinunModule.project(
    "ShinunReader",
    targets: [
        ShinunModule.target(
            "Reader",
            package: "ShinunReader",
            dependencies: [
                .external(name: "Dependencies"),
                .external(name: "DependenciesMacros"),
            ],
            resources: [
                .glob(pattern: .relativeToManifest("Sources/Reader/Resources/LookupExtraction.js")),
            ],
            watchOS: true
        ),
        ShinunModule.target(
            "ReaderTests",
            package: "ShinunReader",
            dependencies: [
                .target(name: "Reader"),
            ],
            tests: true
        ),
        ShinunModule.target(
            "ReaderDictionary",
            package: "ShinunReader",
            dependencies: [
                .target(name: "Reader"),
                .external(name: "CHoshiDicts"),
                .external(name: "Dependencies"),
                .external(name: "DependenciesMacros"),
            ],
            cxx: true,
            unsafeBoundary: true
        ),
        ShinunModule.target(
            "ReaderDictionaryTests",
            package: "ShinunReader",
            dependencies: [
                .target(name: "ReaderDictionary"),
                .target(name: "Reader"),
            ],
            resources: [
                .folderReference(path: .relativeToManifest("Tests/ReaderDictionaryTests/Fixtures")),
            ],
            tests: true,
            cxx: true,
            unsafeBoundary: true
        ),
        ShinunModule.target(
            "ReaderEPUB",
            package: "ShinunReader",
            dependencies: [
                .target(name: "Reader"),
                .project(target: "EPUBKit", path: .relativeToRoot("Libraries/EPUBKit")),
            ],
            watchOS: true
        ),
    ]
)
