//
//  NativeCardView.swift
//  ReviewFeature
//
//  Created by Vladimir Gusev on 20.07.2026.
//

import SwiftUI
import UI
import Theme
import ShinunCardWeb

/// Native SwiftUI renderer for allowlist-simple cards (R11). Renders the
/// side's parsed blocks on a radius-24 `ShinunCard` surface: on the front the
/// first text block is the serif headword and the rest is body copy. Anki back
/// HTML holds `{{FrontSide}}` plus an `<hr>` divider, so on the back the
/// repeated front shrinks and the answer after the divider gets the large type.
/// `<hr>` becomes a hairline.
struct NativeCardView: View {
    let content: NativeCardContent
    let isAnswerSide: Bool
    let mediaFolder: URL?
    /// Replays the side's `[sound:]` files. The web renderer draws its own
    /// button inside the card; the native one needs this.
    var onPlayAudio: (() -> Void)? = nil

    @Environment(\.palette) private var palette

    @ScaledMetric(relativeTo: .largeTitle) private var headwordFront: CGFloat = 48
    @ScaledMetric(relativeTo: .body) private var bodySize: CGFloat = 20
    @ScaledMetric(relativeTo: .title3) private var frontOnBack: CGFloat = 22
    @ScaledMetric(relativeTo: .title) private var answerHeadword: CGFloat = 38
    @ScaledMetric(relativeTo: .title2) private var answerBody: CGFloat = 26
    @ScaledMetric(relativeTo: .body) private var fittedImageIdealHeight: CGFloat = 52

    // The fitted layout comes first so a tall image shrinks to the space left
    // after the text and the card never scrolls. Only text too long for the
    // screen falls back to the scroll view.
    var body: some View {
        ViewThatFits(in: .vertical) {
            card(fitted: true)
                .frame(maxHeight: .infinity, alignment: .top)
            ScrollView {
                card(fitted: false)
            }
        }
    }

    private func card(fitted: Bool) -> some View {
        ShinunCard(
            background: .surface,
            cornerRadius: ShinunRadius.card,
            contentInsets: EdgeInsets(top: 40, leading: 24, bottom: 40, trailing: 24)
        ) {
            VStack(spacing: ShinunSpacing.lg) {
                ForEach(Array(content.blocks.enumerated()), id: \.offset) { index, block in
                    blockView(block, at: index, fitted: fitted)
                }
                if let onPlayAudio, !content.audioFiles.isEmpty {
                    Button(action: onPlayAudio) {
                        Image(systemName: "speaker.wave.2.fill").shinunFont(.cardTitle)
                    }
                    .buttonStyle(.pressScale)
                    .foregroundStyle(palette.accent)
                    .accessibilityLabel("Play audio")
                }
            }
            // An image card fills the height so its image can take the rest;
            // a text card keeps its natural height.
            .frame(maxWidth: .infinity, maxHeight: fitted && hasImage ? .infinity : nil)
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }

    private var hasImage: Bool {
        content.blocks.contains(where: \.isImage)
    }

    /// Index of the first answer block on the back: after the first divider,
    /// or the whole side when the back has no divider.
    private var answerStart: Int? {
        guard isAnswerSide else { return nil }
        return content.blocks.firstIndex(of: .divider).map { $0 + 1 } ?? 0
    }

    private func firstTextIndex(from start: Int) -> Int? {
        content.blocks[start...].firstIndex {
            if case .text = $0 { return true }
            return false
        }
    }

    private func textStyle(at index: Int) -> (size: CGFloat, isHeadline: Bool) {
        guard let answerStart else {
            let isHeadline = index == firstTextIndex(from: 0)
            return (isHeadline ? headwordFront : bodySize, isHeadline)
        }
        if index < answerStart {
            return (frontOnBack, index == firstTextIndex(from: 0))
        }
        let isHeadline = index == firstTextIndex(from: answerStart)
        return (isHeadline ? answerHeadword : answerBody, isHeadline)
    }

    @ViewBuilder
    private func blockView(_ block: NativeCardContent.Block, at index: Int, fitted: Bool) -> some View {
        switch block {
        case .text(let attributed):
            // One `Text` with ternary modifier arguments rather than an
            // if/else over two `Text`s: the branches differed only in font and
            // scale factor, and `_ConditionalContent` would give the same
            // block two structural identities.
            let style = textStyle(at: index)
            Text(attributed)
                .font(.system(
                    size: style.size,
                    weight: style.isHeadline ? .semibold : .regular,
                    design: .serif
                ))
                .minimumScaleFactor(style.isHeadline ? 0.5 : 1)
                .multilineTextAlignment(.center)
                .foregroundStyle(palette.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        case .image(let filename):
            // Decoded and downsampled off the main thread — a full-resolution
            // decode here lands squarely in the answer-reveal frame.
            DownsampledImage(
                url: mediaFolder?.appendingPathComponent(filename),
                maxPixelSize: ShinunImagePixelSize.card
            ) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: ShinunRadius.small, style: .continuous))
            } placeholder: {
                EmptyView()
            }
            // Fitted: a small ideal height lets `ViewThatFits` choose this
            // layout, then the image takes whatever height the text leaves.
            .frame(minHeight: 0, idealHeight: fitted ? fittedImageIdealHeight : nil, maxHeight: fitted ? .infinity : nil)
            .layoutPriority(-1)
        case .divider:
            Rectangle()
                .fill(palette.separator)
                .frame(height: 1)
                .padding(.horizontal, 24)
        }
    }
}

private extension NativeCardContent.Block {
    var isImage: Bool {
        if case .image = self { return true }
        return false
    }
}

#if DEBUG
#Preview("Front") {
    NativeCardView(
        content: .parse(html: "猫"),
        isAnswerSide: false,
        mediaFolder: nil
    )
}

#Preview("Back") {
    NativeCardView(
        content: .parse(html: "Good evening, I'm Peter Green.<hr>ערב טוב, אני פיטר גרין.<br>erev tov, ani piter grin."),
        isAnswerSide: true,
        mediaFolder: nil
    )
}
#endif
