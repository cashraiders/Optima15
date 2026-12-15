import SwiftUI

enum MotiveInk {
    static let orange = Color(red: 0.924, green: 0.283, blue: 0.085)
    static let dark = Color(red: 0.106, green: 0.113, blue: 0.108)
    static let muted = Color(red: 0.35, green: 0.365, blue: 0.354)
    static let line = Color(red: 0.846, green: 0.850, blue: 0.832)
    static let paper = Color.white
    static let studio = Color(red: 0.951, green: 0.950, blue: 0.933)
    static let tint = Color(red: 1, green: 0.942, blue: 0.903)
}

enum MotiveType {
    static func display(_ size: CGFloat) -> Font {
        .custom("BarlowCondensed-Bold", size: size, relativeTo: .title2)
    }

    static func wordmark(_ size: CGFloat) -> Font {
        .custom("BarlowCondensed-ExtraBoldItalic", fixedSize: size)
    }

    static func mono(_ size: CGFloat) -> Font {
        .custom("IBMPlexMono-Medium", size: size, relativeTo: .caption)
    }

    static func body(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
        .custom(weight == .regular ? "Barlow-Regular" : "Barlow-SemiBold", size: size, relativeTo: .body)
    }
}

enum MotiveFormat {
    static func money(_ value: Int) -> String {
        value.formatted(.currency(code: "USD").locale(Locale(identifier: "en_US")).precision(.fractionLength(0)))
    }

    static func number(_ value: Int) -> String {
        value.formatted(.number.locale(Locale(identifier: "en_US")))
    }

    static func lot(_ id: String) -> String {
        guard let serial = id.split(separator: "-").last, let value = Int(serial) else { return "LOT " + id.uppercased() }
        return "LOT " + padded(value, width: 3)
    }

    static func day(_ value: Int) -> String {
        "DAY " + count(value)
    }

    static func count(_ value: Int) -> String {
        padded(value, width: 2)
    }

    private static func padded(_ value: Int, width: Int) -> String {
        let digits = String(value)
        return String(repeating: "0", count: max(0, width - digits.count)) + digits
    }
}

struct MotiveBrandMark: View {
    var body: some View {
        Canvas { context, size in
            let unit = size.width / 3.75
            for index in 0..<3 {
                let x = CGFloat(index) * unit
                var stripe = Path()
                stripe.move(to: CGPoint(x: x, y: size.height))
                stripe.addLine(to: CGPoint(x: x + 0.92 * unit, y: 0))
                stripe.addLine(to: CGPoint(x: x + 1.65 * unit, y: 0))
                stripe.addLine(to: CGPoint(x: x + 0.73 * unit, y: size.height))
                stripe.closeSubpath()
                context.fill(stripe, with: .color(MotiveInk.orange))
            }
        }
        .accessibilityHidden(true)
    }
}

struct MotiveWordmark: View {
    var size: CGFloat = 33

    var body: some View {
        HStack(spacing: size * 0.14) {
            MotiveBrandMark().frame(width: size * 0.85, height: size * 0.55)
            Text("LOTLINE").font(MotiveType.wordmark(size)).tracking(-size * 0.025).fixedSize()
        }
        .foregroundStyle(MotiveInk.dark)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Lotline")
    }
}

struct MotivePhoto: View {
    let asset: String
    var body: some View {
        GeometryReader { geo in
            Image(asset).resizable().scaledToFill()
                .frame(width: geo.size.width, height: geo.size.height)
                .clipped()
        }
        .background(MotiveInk.studio)
        .accessibilityHidden(true)
    }
}

struct MotiveKicker: View {
    let title: String
    var color: Color = MotiveInk.muted
    var body: some View {
        Text(title.uppercased())
            .font(MotiveType.mono(10))
            .tracking(1.05)
            .foregroundStyle(color)
    }
}

struct MotiveRibbon: View {
    var body: some View {
        Canvas { context, size in
            var lines = Path()
            let step: CGFloat = 5
            for x in stride(from: -size.height, through: size.width + size.height, by: step) {
                lines.move(to: CGPoint(x: x, y: size.height))
                lines.addLine(to: CGPoint(x: x + size.height, y: 0))
            }
            context.stroke(lines, with: .color(MotiveInk.line), lineWidth: 0.85)
        }
        .accessibilityHidden(true)
    }
}

struct MotiveMainButton: View {
    let title: String
    var symbol = "arrow.right"
    var action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title).font(MotiveType.body(18, .semibold))
                Spacer()
                Image(systemName: symbol).font(.system(size: 17, weight: .semibold))
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 18)
            .frame(minHeight: 52)
            .background(MotiveInk.orange)
            .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        .buttonStyle(.plain)
    }
}

struct MotiveIconButton: View {
    var icon: String
    var label: String
    var action: () -> Void
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
                .frame(width: 38, height: 36)
                .background(MotiveInk.paper)
                .overlay(RoundedRectangle(cornerRadius: 4).strokeBorder(MotiveInk.line))
                .padding(3)
                .contentShape(Rectangle())
        }
        .foregroundStyle(MotiveInk.dark)
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

struct MotiveBlankSlate: View {
    let icon: String
    let title: String
    let message: String
    let actionTitle: String
    var action: () -> Void
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Image(systemName: icon).foregroundStyle(MotiveInk.orange).font(.system(size: 26))
            Text(title).font(MotiveType.display(31))
            Text(message).font(MotiveType.body(16)).foregroundStyle(MotiveInk.muted)
            Button(action: action) {
                HStack { Text(actionTitle); Image(systemName: "arrow.right") }
                    .font(MotiveType.body(16, .semibold)).padding(.vertical, 8)
            }.foregroundStyle(MotiveInk.dark).buttonStyle(.plain)
        }
        .padding(20).frame(maxWidth: .infinity, alignment: .leading)
        .background(MotiveInk.studio)
    }
}
