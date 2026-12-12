//
//  ShinunHeroSummaryTests.swift
//  UITests
//
//  Created by Vladimir Gusev on 14.05.2026.
//

import Testing
import SwiftUI
@testable import UI
@testable import Theme

@MainActor
@Suite("ShinunHeroSummary")
struct ShinunHeroSummaryTests {
    @Test func buildsWithAllSlots() {
        _ = ShinunHeroSummary(
            eyebrow: "Due today",
            bigNumber: "127",
            subtitle: "cards across 4 decks",
            background: .gradient(start: .blue, end: .purple),
            decoration: { Image(systemName: "chart.line.uptrend.xyaxis") },
            footer: { Button("Start") {} }
        )
    }

    @Test func buildsWithNoEyebrowOrSubtitle() {
        _ = ShinunHeroSummary(
            eyebrow: nil,
            bigNumber: "0",
            subtitle: nil,
            background: .solid(.blue),
            decoration: { EmptyView() },
            footer: { EmptyView() }
        )
    }
}
