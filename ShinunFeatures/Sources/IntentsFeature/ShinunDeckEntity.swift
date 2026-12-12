//
//  ShinunDeckEntity.swift
//  IntentsFeature
//
//  Created by Vladimir Gusev on 19.09.2026.
//

import AppCore
public import AppIntents
import Foundation

public struct ShinunDeckEntity: AppEntity {
    /// `String(deckId)` — `Int64` does not conform to `EntityIdentifier`.
    public var id: String
    public var name: String

    public static let typeDisplayRepresentation: TypeDisplayRepresentation = "Deck"
    public var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(name)")
    }

    public static let defaultQuery = ShinunDeckEntityQuery()

    var deckId: Int64? { Int64(id) }
}

public struct ShinunDeckEntityQuery: EntityQuery {
    public init() {}

    public func entities(for identifiers: [String]) async throws -> [ShinunDeckEntity] {
        Self.allDecks().filter { identifiers.contains($0.id) }
    }

    public func suggestedEntities() async throws -> [ShinunDeckEntity] {
        Self.allDecks()
    }

    static func allDecks() -> [ShinunDeckEntity] {
        WidgetSnapshotStore.allSnapshots()
            .filter { $0.deckId != 0 }
            .map { ShinunDeckEntity(id: String($0.deckId), name: $0.deckName) }
    }
}
