//
//  ShinunCardTests.swift
//  UITests
//
//  Created by Vladimir Gusev on 14.05.2026.
//

import Testing
import SwiftUI
@testable import UI
@testable import Theme

@Suite("ShinunCard")
struct ShinunCardTests {
    @Test func backgroundCasesEnumerate() {
        // .surface and .surfaceElevated should be distinct cases.
        let a: ShinunCardBackground = .surface
        let b: ShinunCardBackground = .surfaceElevated
        switch (a, b) {
        case (.surface, .surfaceElevated): break
        default: Issue.record("Expected distinct cases")
        }
    }

    @MainActor
    @Test func cardWithSurfaceBackgroundBuilds() {
        _ = ShinunCard(background: .surface) {
            Text("hello")
        }
    }

    @MainActor
    @Test func cardWithGradientBackgroundBuilds() {
        _ = ShinunCard(background: .gradient(start: .blue, end: .purple)) {
            Text("hello")
        }
    }
}
