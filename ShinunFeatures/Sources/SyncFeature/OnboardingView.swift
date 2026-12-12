//
//  OnboardingView.swift
//  SyncFeature
//
//  Created by Vladimir Gusev on 30.03.2026.
//

package import SwiftUI
import Theme
import UI
import AppCore
import AnkiSync
import Sharing

package struct OnboardingView: View {
    @Environment(\.palette) private var palette
    @Shared(.onboardingCompleted) private var onboardingCompleted
    @Shared(.syncMode) private var syncMode
    @State private var showServerSetup = false
    @State private var showSyncChoice = false
    @State private var serverURL = ""
    @State private var endpointError: String?

    package init() {}

    @ViewBuilder
    package var body: some View {
        if showSyncChoice {
            syncChoice
        } else {
            WelcomeFlowView {
                withAnimation(ShinunMotion.standard) { showSyncChoice = true }
            }
            .transition(ShinunMotion.reveal)
        }
    }

    private var syncChoice: some View {
        VStack(spacing: ShinunSpacing.xxl) {
            Spacer()

            Image(systemName: "rectangle.stack.fill")
                .font(.system(size: 64))
                .foregroundStyle(palette.accent)

            Text("Stay in sync")
                .shinunFont(.displayHero)
                .foregroundStyle(palette.textPrimary)

            Text("Choose how to sync your collection")
                .shinunFont(.body)
                .foregroundStyle(palette.textSecondary)

            VStack(spacing: ShinunSpacing.md) {
                if showServerSetup {
                    VStack(spacing: ShinunSpacing.md) {
                        AnkiMobileAttributionView()
                            .padding(.horizontal)

                        TextField("Server URL", text: $serverURL)
                            .textFieldStyle(.roundedBorder)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .keyboardType(.URL)
                            .padding(.horizontal)

                        if let endpointError {
                            Text(endpointError)
                                .shinunStatusText(.danger, font: .caption)
                                .padding(.horizontal)
                        }

                        Button("Continue") {
                            saveAndContinue()
                        }
                        .buttonStyle(ShinunPrimaryButtonStyle())
                        .disabled(serverURL.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

                        Button("Back") {
                            withAnimation(ShinunMotion.standard) { showServerSetup = false }
                        }
                        .shinunFont(.caption)
                        .foregroundStyle(palette.textSecondary)
                    }
                    .transition(.opacity)
                } else {
                    VStack(spacing: ShinunSpacing.md) {
                        Button {
                            withAnimation(ShinunMotion.standard) { showServerSetup = true }
                        } label: {
                            Label("Custom Server", systemImage: "server.rack")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(ShinunPrimaryButtonStyle())

                        Button {
                            $syncMode.withLock { $0 = .local }
                            $onboardingCompleted.withLock { $0 = true }
                        } label: {
                            Label("Use Locally", systemImage: "iphone")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(ShinunSecondaryButtonStyle())
                    }
                    .transition(.opacity)
                }
            }
            .padding(.horizontal, 32)

            Text("You can change this anytime in sync settings")
                .shinunFont(.micro)
                .foregroundStyle(palette.textTertiary)

            Spacer()
        }
        .background(palette.background)
    }

}

private extension OnboardingView {
    func saveAndContinue() {
        do {
            let url = try SyncEndpoint.normalized(serverURL)
            try KeychainHelper.saveEndpoint(url)
            endpointError = nil
            $syncMode.withLock { $0 = .custom }
            $onboardingCompleted.withLock { $0 = true }
        } catch {
            endpointError = error.localizedDescription
        }
    }
}

#if DEBUG

// MARK: - Preview

#Preview {
    OnboardingView()
}
#endif
