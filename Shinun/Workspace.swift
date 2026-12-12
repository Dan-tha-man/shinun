import ProjectDescription

let app: TargetReference = .project(path: ".", target: "Shinun")

let testGroups: [(project: Path, parallel: Bool, names: [String])] = [
    (".", false, ["ShinunUITests"]),
    (".", true, ["ShinunTests"]),
    ("../ShinunReader", true, ["ReaderTests", "ReaderDictionaryTests"]),
    ("..", true, ["AnkiKitTests", "AnkiProtoBridgeTests", "ShinunCardWebTests", "AnkiServicesTests", "AnkiClientsTests", "AnkiSyncTests"]),
    ("../ShinunFeatures", true, ["AppCoreTests", "StatsFeatureTests", "BrowseFeatureTests", "DecksFeatureTests", "SyncFeatureTests", "WidgetFeatureTests"]),
    ("../ShinunFeatures", false, ["AppSharedTests", "SettingsFeatureTests"]),
    ("../ShinunUI", true, ["ThemeTests", "UITests"]),
]

let testTargets: [TestableTarget] = testGroups.flatMap { group in
    group.names.map { name in
        TestableTarget.testableTarget(
            target: .project(path: group.project, target: name),
            parallelization: group.parallel ? .enabled : .disabled
        )
    }
}

// The scheme lives here, not in Project.swift: a project scheme cannot list test targets from other projects.
let workspace = Workspace(
    name: "Shinun",
    projects: ["."],
    schemes: [
        .scheme(
            name: "Shinun",
            buildAction: .buildAction(targets: [app]),
            testAction: .targets(testTargets, expandVariableFromTarget: app),
            runAction: .runAction(configuration: .debug, executable: app),
            archiveAction: .archiveAction(configuration: .release),
            profileAction: .profileAction(configuration: .release, executable: app),
            analyzeAction: .analyzeAction(configuration: .debug)
        ),
    ]
)
