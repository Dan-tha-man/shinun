//
//  StudyDeckIntent.swift
//  IntentsFeature
//
//  Created by Vladimir Gusev on 19.09.2026.
//

public import AppIntents
import Foundation

/// "Study Korean in Shinun" — opens the app straight into the reviewer.
public struct StudyDeckIntent: AppIntent {
    public init() {}

    public static let title: LocalizedStringResource = "Study Deck"
    public static let description = IntentDescription(
        "Opens Shinun and starts reviewing a deck.",
        categoryName: "Review"
    )
    public static let openAppWhenRun = true

    @Parameter(title: "Deck")
    public var deck: ShinunDeckEntity

    public static var parameterSummary: some ParameterSummary {
        Summary("Study \(\.$deck)")
    }

    public func perform() async throws -> some IntentResult & OpensIntent {
        guard let deckId = deck.deckId,
              let url = URL(string: "shinun://review?deckId=\(deckId)")
        else { throw ShinunIntentError.badDeckId }
        return .result(opensIntent: OpenURLIntent(url))
    }
}
