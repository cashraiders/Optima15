import SwiftUI

enum MotiveDeskStyle {
    static func label(_ text: String, color: Color = MotiveInk.muted, size: CGFloat = 10) -> some View {
        Text(text.uppercased())
            .font(MotiveType.mono(size))
            .tracking(1.15)
            .foregroundStyle(color)
    }

    static func title(_ text: String, size: CGFloat = 36) -> some View {
        Text(text)
            .font(MotiveType.display(size))
            .foregroundStyle(MotiveInk.dark)
            .fixedSize(horizontal: false, vertical: true)
    }

    static func bodyCopy(_ text: String, size: CGFloat = 14) -> some View {
        Text(text)
            .font(MotiveType.body(size))
            .foregroundStyle(MotiveInk.muted)
            .fixedSize(horizontal: false, vertical: true)
    }

    static func rule() -> some View {
        Rectangle().fill(MotiveInk.line).frame(height: 1).accessibilityHidden(true)
    }

    static func amount(_ value: Int) -> String {
        MotiveFormat.money(value)
    }

    static func signedAmount(_ value: Int) -> String {
        if value > 0 { return "+" + amount(value) }
        if value < 0 { return "−" + amount(abs(value)) }
        return amount(0)
    }

    static func section(_ text: String, trailing: String? = nil) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            title(text, size: 25)
            Spacer(minLength: 4)
            if let trailing { label(trailing) }
        }
        .accessibilityAddTraits(.isHeader)
    }

    static func metric(_ caption: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            label(caption)
            Text(value)
                .font(MotiveType.display(25))
                .foregroundStyle(MotiveInk.dark)
                .minimumScaleFactor(0.65)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    static func tableRow(_ caption: String, _ value: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(caption).font(MotiveType.body(14)).foregroundStyle(MotiveInk.muted)
            Spacer(minLength: 4)
            Text(value)
                .font(MotiveType.body(14, .semibold))
                .foregroundStyle(MotiveInk.dark)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, 11)
        .accessibilityElement(children: .combine)
    }

    static func badge(_ text: String, active: Bool = false) -> some View {
        label(text, color: active ? MotiveInk.orange : MotiveInk.dark, size: 9)
            .padding(.horizontal, 8)
            .padding(.vertical, 5)
            .background(active ? MotiveInk.orange.opacity(0.08) : MotiveInk.studio)
    }

    static func action(_ text: String, symbol: String, style: MotiveActionTone = .primary, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Text(text)
                    .font(MotiveType.body(15, .semibold))
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 2)
                Image(systemName: symbol).font(.system(size: 13, weight: .semibold))
            }
            .padding(.horizontal, 15)
            .frame(maxWidth: .infinity, minHeight: 48)
            .contentShape(Rectangle())
        }
        .buttonStyle(MotiveDeskButtonStyle(tone: style))
        .accessibilityLabel(text)
    }

    static func iconButton(_ symbol: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 15, weight: .semibold))
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }

    static func dialogHeader(_ kicker: String, title: String, dismiss: @escaping () -> Void) -> some View {
        VStack(alignment: .leading, spacing: 1) {
            HStack {
                label(kicker, color: MotiveInk.orange)
                Spacer()
                iconButton("xmark", label: "Close", action: dismiss)
            }
            Self.title(title, size: 38)
        }
    }

    static func feedback(_ text: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Image(systemName: "info.circle").font(.system(size: 14))
            Text(text)
                .font(MotiveType.body(14))
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .foregroundStyle(MotiveInk.dark)
        .padding(13)
        .background(MotiveInk.studio)
        .accessibilityElement(children: .combine)
    }
}

enum MotiveActionTone { case primary, secondary }

private struct MotiveDeskButtonStyle: ButtonStyle {
    let tone: MotiveActionTone
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(tone == .secondary ? MotiveInk.dark : Color.white)
            .background(fillColor())
            .overlay {
                Rectangle().strokeBorder(tone == .secondary ? MotiveInk.line : .clear, lineWidth: 1)
            }
            .opacity(isEnabled ? (configuration.isPressed ? 0.78 : 1) : 0.45)
    }

    private func fillColor() -> Color {
        switch tone {
        case .primary: MotiveInk.orange
        case .secondary: MotiveInk.paper
        }
    }
}

struct MotiveDeskTabs<Choice: Hashable>: View {
    let choices: [Choice]
    @Binding var selected: Choice
    let label: (Choice) -> String

    var body: some View {
        HStack(spacing: 0) {
            ForEach(choices, id: \.self) { choice in
                Button {
                    withAnimation(.easeOut(duration: 0.2)) { selected = choice }
                } label: {
                    Text(label(choice))
                        .font(MotiveType.body(13, selected == choice ? .bold : .medium))
                        .foregroundStyle(selected == choice ? MotiveInk.dark : MotiveInk.muted)
                        .padding(.horizontal, 2)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .overlay(alignment: .bottom) {
                            Rectangle()
                                .fill(selected == choice ? MotiveInk.orange : MotiveInk.line)
                                .frame(height: selected == choice ? 3 : 1)
                        }
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selected == choice ? .isSelected : [])
            }
        }
    }
}

enum MotiveDeskFilter: String, CaseIterable {
    case all = "All stock"
    case workshop = "In workshop"
    case listed = "For sale"

    func includes(_ car: MotiveCar) -> Bool {
        switch self {
        case .all: true
        case .workshop: car.listPrice == nil
        case .listed: car.listPrice != nil
        }
    }

    func emptyTitle() -> String {
        switch self {
        case .all: "Your garage is open"
        case .workshop: "The workshop is clear"
        case .listed: "No cars on the forecourt"
        }
    }

    func emptyMessage() -> String {
        switch self {
        case .all: "Source your first vehicle from the market. Each purchase gets its own work order and sales record."
        case .workshop: "Unlisted vehicles appear here while you inspect them and complete any repairs."
        case .listed: "Open a vehicle in stock and set its asking price to start receiving buyer offers."
        }
    }
}
