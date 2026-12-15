import SwiftUI

enum MotiveInductionPage: Int, CaseIterable {
    case source, inspect, specialize

    var heading: (String, String) {
        switch self {
        case .source: ("Source your", "first car.")
        case .inspect: ("Inspect the", "details.")
        case .specialize: ("Choose your", "specialty.")
        }
    }

    var explanation: String {
        switch self {
        case .source: "You start with $48,500. Search the market for used cars and negotiate your first purchase."
        case .inspect: "Check six vehicle systems, use the findings to bargain, then decide which repairs will earn their keep."
        case .specialize: "Your specialty gives you an edge on matching stock. You can change it later in Settings."
        }
    }
}

struct MotiveInduction: View {
    @EnvironmentObject private var dealer: MotiveDealership
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var page = MotiveInductionPage.source
    @State private var specialty: MotiveSpecialty
    let finish: () -> Void
    let isReplay: Bool

    init(initial: MotiveSpecialty, isReplay: Bool = false, finish: @escaping () -> Void) {
        _specialty = State(initialValue: initial)
        self.isReplay = isReplay
        self.finish = finish
    }

    var body: some View {
        VStack(spacing: 0) {
            inductionHeader()
            GeometryReader { geo in
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        pageCounter()
                        if page != .specialize {
                            photoPlate().padding(.top, 14)
                        }
                        pageHeading().padding(.top, page == .specialize ? 21 : 18)
                        Text(page.explanation).font(MotiveType.body(18))
                            .foregroundStyle(MotiveInk.muted).fixedSize(horizontal: false, vertical: true)
                            .padding(.top, 12)
                        if page == .specialize { specialties().padding(.top, 21) }
                        Spacer(minLength: 12)
                    }.padding(.horizontal, 22)
                        .padding(.top, 18)
                        .frame(maxWidth: .infinity, minHeight: geo.size.height, alignment: .topLeading)
                }
                .id(page)
            }
            HStack(spacing: 9) {
                if page != .source {
                    Button(action: back) {
                        Image(systemName: "arrow.left").frame(width: 50, height: 52)
                            .overlay(RoundedRectangle(cornerRadius: 4).strokeBorder(MotiveInk.line))
                    }.buttonStyle(.plain).accessibilityLabel("Previous step")
                }
                MotiveMainButton(title: page == .specialize ? (isReplay ? "Finish guide" : "Open dealership") : "Continue", action: next)
            }.padding(.horizontal, 22).padding(.top, 8).padding(.bottom, 14)
        }.background(.white).foregroundStyle(MotiveInk.dark)
    }

    private func inductionHeader() -> some View {
        HStack {
            MotiveWordmark()
            Spacer()
            Button(action: finish) {
                HStack(spacing: 5) { Text("Skip"); Image(systemName: "arrow.right") }
                    .font(MotiveType.body(16, .semibold)).padding(.vertical, 10)
            }.buttonStyle(.plain).accessibilityLabel("Skip onboarding")
        }.padding(.horizontal, 22).frame(minHeight: 56)
            .overlay(alignment: .bottom) { Rectangle().fill(MotiveInk.line).frame(height: 1) }
    }

    private func pageCounter() -> some View {
        HStack {
            HStack(spacing: 6) {
                ForEach(MotiveInductionPage.allCases, id: \.rawValue) { step in
                    Capsule().fill(step.rawValue <= page.rawValue ? MotiveInk.orange : MotiveInk.line)
                        .frame(width: step == page ? 22 : 10, height: 3)
                }.accessibilityHidden(true)
                MotiveKicker(title: "Dealer induction")
            }
            Spacer()
            Text(MotiveFormat.count(page.rawValue + 1) + " / 03")
                .font(MotiveType.mono(10)).foregroundStyle(MotiveInk.muted)
        }.accessibilityElement(children: .combine)
    }

    private func photoPlate() -> some View {
        let first = page == .source
        return VStack(spacing: 0) {
            ZStack(alignment: .topLeading) {
                MotivePhoto(asset: first ? "hero-sprint" : "alder-forty")
                    .aspectRatio(1.46, contentMode: .fit)
                HStack(spacing: 6) {
                    Rectangle().fill(MotiveInk.orange).frame(width: 5, height: 5)
                    Text(first ? "MARKET LOT" : "INSPECTION BAY")
                        .font(MotiveType.mono(10)).tracking(0.7)
                }.padding(.horizontal, 9).padding(.vertical, 6)
                    .foregroundStyle(.white).background(MotiveInk.dark).padding(11)
            }
            HStack {
                Text(first ? "1986  /  VESPER SPRINT" : "1992  /  ALDER FORTY")
                    .font(MotiveType.mono(10)).tracking(0.65)
                Spacer()
                MotiveRibbon().frame(width: 44, height: 10)
            }.padding(.horizontal, 11).padding(.vertical, 8).background(MotiveInk.studio)
        }.clipShape(RoundedRectangle(cornerRadius: 4))
    }

    private func pageHeading() -> some View {
        let title = page.heading
        return VStack(alignment: .leading, spacing: -7) {
            Text(title.0)
            Text(title.1).foregroundStyle(MotiveInk.orange)
        }.font(MotiveType.display(62)).tracking(-1.3).accessibilityElement(children: .combine)
    }

    private func specialties() -> some View {
        VStack(spacing: 8) {
            ForEach(MotiveSpecialty.allCases) { choice in
                MotiveSpecialtyRow(choice: choice, selected: specialty == choice) { specialty = choice }
            }
        }
    }

    private func next() {
        if let following = MotiveInductionPage(rawValue: page.rawValue + 1) {
            setPage(following)
        } else {
            dealer.changeSpecialty(specialty)
            finish()
        }
    }

    private func back() {
        if let previous = MotiveInductionPage(rawValue: page.rawValue - 1) { setPage(previous) }
    }

    private func setPage(_ destination: MotiveInductionPage) {
        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.18)) { page = destination }
    }
}

struct MotiveSpecialtyRow: View {
    let choice: MotiveSpecialty
    let selected: Bool
    var choose: () -> Void

    private var detail: String {
        switch choice {
        case .budget: "Everyday hatchbacks and estates"
        case .sport: "Performance coupés and grand tourers"
        case .collector: "Rare classics and period editions"
        }
    }

    var body: some View {
        Button(action: choose) {
            HStack(spacing: 12) {
                Image(systemName: choice.symbol).font(.system(size: 19, weight: .medium))
                    .foregroundStyle(selected ? MotiveInk.orange : MotiveInk.dark)
                    .frame(width: 32)
                VStack(alignment: .leading, spacing: 2) {
                    Text(choice.title).font(MotiveType.body(18, .semibold))
                    Text(detail).font(MotiveType.body(14)).foregroundStyle(MotiveInk.muted)
                }
                Spacer()
                Image(systemName: selected ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(selected ? MotiveInk.orange : MotiveInk.line)
            }.padding(13).frame(maxWidth: .infinity, alignment: .leading).background(selected ? MotiveInk.tint : .white)
                .clipShape(RoundedRectangle(cornerRadius: 4))
                .overlay(RoundedRectangle(cornerRadius: 4).strokeBorder(selected ? MotiveInk.orange : MotiveInk.line))
        }.buttonStyle(.plain).accessibilityAddTraits(selected ? .isSelected : [])
    }
}

struct MotiveStartingPlate: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var progress = false
    var body: some View {
        VStack(spacing: 18) {
            MotiveWordmark(size: 54)
            ZStack(alignment: .leading) {
                Capsule().fill(MotiveInk.studio)
                Capsule().fill(MotiveInk.orange).frame(width: progress ? 105 : 18)
            }.frame(width: 105, height: 3)
            .animation(reduceMotion ? nil : .easeOut(duration: 0.75), value: progress)
        }.frame(maxWidth: .infinity, maxHeight: .infinity).background(.white)
            .onAppear { progress = true }.accessibilityElement(children: .ignore)
            .accessibilityLabel("Opening Lotline")
    }
}
