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
/// side's parsed blocks on a radius-24 `ShinunCard` surface: the first text
/// block is the serif headword (large on the front, reduced on the back —
/// Anki back HTML already contains `{{FrontSide}}` plus an `<hr>` divider),
/// remaining text blocks are body copy, `<hr>` becomes a hairline.
struct NativeCardView: View {
    let content: NativeCardContent
    let isAnswerSide: Bool
    let mediaFolder: URL?
    /// Replays the side's `[sound:]` files. The web renderer draws its own
    /// button inside the card; the native one needs this.
    var onPlayAudio: (() -> Void)? = nil

    @Environment(\.palette) private var palette

    @ScaledMetric(relativeTo: .largeTitle) private var headwordFront: CGFloat = 48
    @ScaledMetric(relativeTo: .title) private var headwordBack: CGFloat = 34
    @ScaledMetric(relativeTo: .body) private var bodySize: CGFloat = 20
    @ScaledMetric(relativeTo: .title3) private var compactHeadword: CGFloat = 22
    @ScaledMetric(relativeTo: .body) private var thumbnailSide: CGFloat = 52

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
                if let split = compactSplit {
                    compactFront(split.front)
                    blockList(split.rest, fitted: fitted, firstText: nil)
                } else {
                    blockList(content.blocks[...], fitted: fitted, firstText: firstTextIndex)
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

    private func blockList(
        _ blocks: ArraySlice<NativeCardContent.Block>,
        fitted: Bool,
        firstText: Int?
    ) -> some View {
        ForEach(Array(blocks.enumerated()), id: \.offset) { offset, block in
            blockView(block, isFirst: blocks.startIndex + offset == firstText, fitted: fitted)
        }
    }

    private var hasImage: Bool {
        content.blocks.contains(where: \.isImage)
    }

    /// The back repeats the front (`{{FrontSide}}` + `<hr>`). When that front
    /// part holds an image, it collapses to one row so the answer gets the room.
    private var compactSplit: (
        front: ArraySlice<NativeCardContent.Block>,
        rest: ArraySlice<NativeCardContent.Block>
    )? {
        guard isAnswerSide,
              let divider = content.blocks.firstIndex(of: .divider)
        else { return nil }
        let front = content.blocks[..<divider]
        guard front.contains(where: \.isImage) else { return nil }
        return (front, content.blocks[divider...])
    }

    private func compactFront(_ blocks: ArraySlice<NativeCardContent.Block>) -> some View {
        HStack(spacing: ShinunSpacing.md) {
            ForEach(Array(blocks.enumerated()), id: \.offset) { _, block in
                if case .image(let filename) = block {
                    DownsampledImage(
                        url: mediaFolder?.appendingPathComponent(filename),
                        maxPixelSize: ShinunImagePixelSize.cover
                    ) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: thumbnailSide, height: thumbnailSide)
                            .clipShape(RoundedRectangle(cornerRadius: ShinunRadius.small, style: .continuous))
                    } placeholder: {
                        Color.clear.frame(width: thumbnailSide, height: thumbnailSide)
                    }
                }
            }
            VStack(alignment: .leading, spacing: ShinunSpacing.xs) {
                ForEach(Array(blocks.enumerated()), id: \.offset) { _, block in
                    if case .text(let attributed) = block {
                        Text(attributed)
                            .font(.system(size: compactHeadword, weight: .semibold, design: .serif))
                            .foregroundStyle(palette.textPrimary)
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    private var firstTextIndex: Int? {
        content.blocks.firstIndex {
            if case .text = $0 { return true }
            return false
        }
    }

    @ViewBuilder
    private func blockView(_ block: NativeCardContent.Block, isFirst: Bool, fitted: Bool) -> some View {
        switch block {
        case .text(let attributed):
            // One `Text` with ternary modifier arguments rather than an
            // if/else over two `Text`s: the branches differed only in font and
            // scale factor, and `_ConditionalContent` would give the same
            // block two structural identities.
            Text(attributed)
                .font(.system(
                    size: isFirst ? (isAnswerSide ? headwordBack : headwordFront) : bodySize,
                    weight: isFirst ? .semibold : .regular,
                    design: .serif
                ))
                .minimumScaleFactor(isFirst ? 0.5 : 1)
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
            .frame(minHeight: 0, idealHeight: fitted ? thumbnailSide : nil, maxHeight: fitted ? .infinity : nil)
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
        content: .parse(html: "猫<hr>cat<br><i>The cat sat on the mat.</i>"),
        isAnswerSide: true,
        mediaFolder: nil
    )
}
#endif
