#!/usr/bin/env swift
// Renders the Shinun app icon: a white ש flashcard over a faint second card
// on deep teal. Run from the repo root: swift scripts/render-app-icons.swift
import CoreGraphics
import CoreText
import CryptoKit
import Foundation

let ground = "#12394A"
let ink = "#12394A"
let card = "#FFFFFF"
let backCard = "#9FF3EC"

let iconDir = URL(fileURLWithPath: "AmgiApp/Resources/AppIcons/Shinun.icon")
// Frank Ruhl Libre (SIL OFL 1.1), fetched rather than vendored.
let fontSource = URL(string: "https://github.com/google/fonts/raw/main/ofl/frankruhllibre/FrankRuhlLibre%5Bwght%5D.ttf")!
let fontSHA256 = "f9bf26966681037aae894b031bd0dcf2c1bfdfa128dd0640cf276fe62a338a43"
let fontURL = FileManager.default.temporaryDirectory.appendingPathComponent("FrankRuhlLibre.ttf")

func fetchFont() throws {
    if !FileManager.default.fileExists(atPath: fontURL.path) {
        try Data(contentsOf: fontSource).write(to: fontURL)
    }
    let digest = SHA256.hash(data: try Data(contentsOf: fontURL)).map { String(format: "%02x", $0) }.joined()
    guard digest == fontSHA256 else {
        try? FileManager.default.removeItem(at: fontURL)
        fatalError("\(fontSource) changed: SHA-256 \(digest)")
    }
}

/// The variable font at its Black (900) weight.
func blackFont(size: CGFloat) -> CTFont {
    guard let descriptors = CTFontManagerCreateFontDescriptorsFromURL(fontURL as CFURL) as? [CTFontDescriptor],
          let first = descriptors.first else { fatalError("Unreadable font at \(fontURL.path)") }
    let weightAxis = 0x7767_6874 // 'wght'
    let black = CTFontDescriptorCreateCopyWithVariation(first, weightAxis as CFNumber, 900)
    return CTFontCreateWithFontDescriptor(black, size, nil)
}

// Glyph outlines in the 100×100 y-down box, centred on their ink bounds at
// `centre`: the font's em box sits away from the visible strokes.
func glyphPath(_ text: String, size: CGFloat, centre: CGPoint) -> CGPath {
    let font = blackFont(size: size)
    let line = CTLineCreateWithAttributedString(NSAttributedString(
        string: text,
        attributes: [NSAttributedString.Key(kCTFontAttributeName as String): font]
    ))
    let glyphs = CGMutablePath()
    for run in CTLineGetGlyphRuns(line) as! [CTRun] {
        let count = CTRunGetGlyphCount(run)
        var ids = [CGGlyph](repeating: 0, count: count)
        var positions = [CGPoint](repeating: .zero, count: count)
        CTRunGetGlyphs(run, CFRange(location: 0, length: count), &ids)
        CTRunGetPositions(run, CFRange(location: 0, length: count), &positions)
        for (glyph, position) in zip(ids, positions) {
            var flip = CGAffineTransform(a: 1, b: 0, c: 0, d: -1, tx: position.x, ty: -position.y)
            if let outline = CTFontCreatePathForGlyph(font, glyph, &flip) { glyphs.addPath(outline) }
        }
    }
    let bounds = glyphs.boundingBoxOfPath
    var move = CGAffineTransform(translationX: centre.x - bounds.midX, y: centre.y - bounds.midY)
    return glyphs.copy(using: &move)!
}

func svgPathData(_ path: CGPath) -> String {
    func point(_ p: CGPoint) -> String { String(format: "%.2f %.2f", p.x, p.y) }
    var commands: [String] = []
    path.applyWithBlock { element in
        let p = element.pointee.points
        switch element.pointee.type {
        case .moveToPoint: commands.append("M\(point(p[0]))")
        case .addLineToPoint: commands.append("L\(point(p[0]))")
        case .addQuadCurveToPoint: commands.append("Q\(point(p[0])) \(point(p[1]))")
        case .addCurveToPoint: commands.append("C\(point(p[0])) \(point(p[1])) \(point(p[2]))")
        case .closeSubpath: commands.append("Z")
        @unknown default: fatalError("Unknown path element")
        }
    }
    return commands.joined(separator: " ")
}

func srgb(_ hex: String) -> String {
    let value = Int(hex.dropFirst(), radix: 16)!
    let channels = [(value >> 16) & 0xFF, (value >> 8) & 0xFF, value & 0xFF]
        .map { String(format: "%.5f", Double($0) / 255) }
    return "srgb:\(channels.joined(separator: ",")),1.00000"
}

func write(_ data: Data, to url: URL) throws {
    try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    try data.write(to: url)
}

try fetchFont()

// Cards are 47×64 units, tilted apart; the letter turns with the front card.
let front = CGPoint(x: 50, y: 50.9)
let letter = svgPathData(glyphPath("ש", size: 48, centre: front))
let mark = """
<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 100 100">\
<rect x="26.4" y="17.3" width="47.2" height="63.6" rx="7.3" fill="\(backCard)" fill-opacity="0.3" transform="rotate(-11 50 49.1)"/>\
<g transform="rotate(5 50 50.9)">\
<rect x="26.4" y="19.1" width="47.2" height="63.6" rx="7.3" fill="\(card)"/>\
<path d="\(letter)" fill="\(ink)"/>\
</g></svg>

"""
try write(Data(mark.utf8), to: iconDir.appendingPathComponent("Assets/mark.svg"))

let iconJSON: [String: Any] = [
    "fill": ["solid": srgb(ground)],
    "groups": [["layers": [["glass": true, "image-name": "mark.svg", "name": "mark"]]]],
    "supported-platforms": ["circles": ["watchOS"], "squares": "shared"],
]
var json = try JSONSerialization.data(
    withJSONObject: iconJSON, options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes])
json.append(0x0A)
try write(json, to: iconDir.appendingPathComponent("icon.json"))
print("Rendered \(iconDir.path)")
