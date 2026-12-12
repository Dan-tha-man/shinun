//
//  ShinunWidgetBundle.swift
//  ShinunWidget
//
//  Created by Vladimir Gusev on 07.04.2026.
//

import WidgetKit
import SwiftUI
import WidgetFeature

@main
struct ShinunWidgetBundle: WidgetBundle {
    var body: some Widget {
        ShinunWidget()
        WordSpotlightWidget()
    }
}
