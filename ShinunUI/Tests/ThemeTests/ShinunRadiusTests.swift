//
//  ShinunRadiusTests.swift
//  ThemeTests
//
//  Created by Vladimir Gusev on 14.07.2026.
//

import Testing
import CoreGraphics
@testable import Theme

@Suite("ShinunRadius tokens")
struct ShinunRadiusTests {
    @Test func tokenValuesMatchMinimalDesignLanguage() {
        if #available(iOS 26, macOS 26, watchOS 26, *) {
            #expect(ShinunRadius.small == 12)
            #expect(ShinunRadius.inset == 18)
            #expect(ShinunRadius.hero == 22)
            #expect(ShinunRadius.control == 14)
            #expect(ShinunRadius.card == 26)
        } else {
            #expect(ShinunRadius.small == 8)
            #expect(ShinunRadius.inset == 12)
            #expect(ShinunRadius.hero == 14)
            #expect(ShinunRadius.control == 10)
            #expect(ShinunRadius.card == 24)
        }
        #expect(ShinunRadius.pill == 28)
    }

    @Test func displayHeroTrackingTightened() {
        #expect(ShinunFont.displayHero.tracking == -0.6)
    }
}
