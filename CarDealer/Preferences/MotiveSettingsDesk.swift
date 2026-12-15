import SwiftUI
import StoreKit

enum MotiveOfficeLinks {
    static let privacyPolicy = URL(string: MotiveLaneGlyphs.privacyPolicyURL)!
}

enum MotiveOfficeSheet: String, Identifiable {
    case specialty, guide, calculator
    var id: Self { self }
}

struct MotiveSettingsDesk: View {
    @EnvironmentObject private var dealer: MotiveDealership
    @EnvironmentObject private var wire: MotiveMarketWire
    @Environment(\.requestReview) private var requestReview
    @Environment(\.openURL) private var openURL
    @State private var sheet: MotiveOfficeSheet?
    var replay: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                heading()
                headingLabel("Dealership")
                officeRow("steeringwheel", "Trading specialty", detail: dealer.state.specialty.title) { sheet = .specialty }
                officeRow("function", "Deal calculator") { sheet = .calculator }
                headingLabel("Market connection")
                connectionPanel()
                headingLabel("Help & information")
                officeRow("book.closed", "Dealer handbook") { sheet = .guide }
                officeRow("play.rectangle", "Replay onboarding", action: replay)
                officeRow("star", "Rate App") { requestReview() }
                officeRow("hand.raised", "Privacy policy", symbol: "arrow.up.right") { openURL(MotiveOfficeLinks.privacyPolicy) }
                HStack {
                    MotiveWordmark(size: 22)
                    Spacer()
                    Text(versionLabel()).font(MotiveType.mono(10)).foregroundStyle(MotiveInk.muted)
                }.padding(.top, 30)
            }.padding(.horizontal, 20).padding(.bottom, 28)
        }.sheet(item: $sheet) { destination in sheetContent(destination) }
    }

    private func heading() -> some View {
        VStack(alignment: .leading, spacing: 2) {
            MotiveKicker(title: "Dealer office")
            Text("Settings").font(MotiveType.display(46)).tracking(-1)
        }.padding(.top, 20)
    }

    private func headingLabel(_ text: String) -> some View {
        MotiveKicker(title: text, color: MotiveInk.muted).padding(.top, 24).padding(.bottom, 8)
    }

    private func officeRow(_ icon: String, _ title: String, detail: String? = nil, symbol: String = "chevron.right", action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon).frame(width: 23).foregroundStyle(MotiveInk.muted)
                Text(title).font(MotiveType.body(17, .semibold))
                Spacer()
                if let detail { Text(detail).font(MotiveType.body(15)).foregroundStyle(MotiveInk.muted) }
                Image(systemName: symbol).font(.system(size: 12, weight: .semibold))
            }
            .padding(.vertical, 15).contentShape(Rectangle())
            .overlay(alignment: .bottom) { Rectangle().fill(MotiveInk.line).frame(height: 1) }
        }.buttonStyle(.plain)
    }

    private func connectionPanel() -> some View {
        HStack(spacing: 13) {
            Image(systemName: "waveform.path.ecg").font(.system(size: 22)).foregroundStyle(MotiveInk.orange)
            VStack(alignment: .leading, spacing: 4) {
                Text(wire.status).font(MotiveType.body(17, .semibold))
                Text(wire.headline).font(MotiveType.body(15)).foregroundStyle(MotiveInk.muted)
            }
        }.padding(14).frame(maxWidth: .infinity, alignment: .leading).background(MotiveInk.studio)
    }

    private func versionLabel() -> String {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
        return "VERSION " + version
    }

    @ViewBuilder private func sheetContent(_ target: MotiveOfficeSheet) -> some View {
        switch target {
        case .specialty:
            MotiveOfficePage(title: "Trading specialty", section: "Dealer profile") {
                VStack(spacing: 10) {
                    ForEach(MotiveSpecialty.allCases) { choice in
                        MotiveSpecialtyRow(choice: choice, selected: dealer.state.specialty == choice) {
                            dealer.changeSpecialty(choice)
                            sheet = nil
                        }
                    }
                }
            }.presentationDetents([.medium, .large])
        case .guide: MotiveDealerHandbook()
        case .calculator: MotiveMarginWorksheet()
        }
    }
}

struct MotiveOfficePage<Contents: View>: View {
    @Environment(\.dismiss) private var dismiss
    let title: String
    let section: String
    @ViewBuilder var contents: () -> Contents
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                MotiveKicker(title: section)
                Spacer()
                MotiveIconButton(icon: "xmark", label: "Close") { dismiss() }
            }.padding(.horizontal, 20).padding(.top, 10)
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text(title).font(MotiveType.display(41)).tracking(-0.7)
                    contents()
                }.frame(maxWidth: .infinity, alignment: .leading).padding(20)
            }.scrollDismissesKeyboard(.interactively)
        }.background(.white).foregroundStyle(MotiveInk.dark)
            .presentationDragIndicator(.visible)
    }
}

struct MotiveHandbookEntry: Identifiable {
    let title: String
    let symbol: String
    let detail: String
    var id: String { title }
}

struct MotiveDealerHandbook: View {
    @State private var expanded: String? = "Source a vehicle"
    private let entries = [
        MotiveHandbookEntry(title: "Source a vehicle", symbol: "magnifyingglass", detail: "Compare the asking price, model year and mileage on the Market floor. Filter by specialty or use the bookmark to keep a listing on your watchlist."),
        MotiveHandbookEntry(title: "Read the inspection", symbol: "list.bullet.clipboard", detail: "Open the vehicle file and check each of the six systems. The report records symptoms and repair estimates. A clear system needs no workshop spending."),
        MotiveHandbookEntry(title: "Negotiate with a seller", symbol: "bubble.left.and.bubble.right", detail: "Choose an offer below the asking price. A seller can counter. Inspecting faults helps you make a case for a lower price. Confirm the final purchase to move the car into your garage."),
        MotiveHandbookEntry(title: "Budget for repairs", symbol: "wrench.and.screwdriver", detail: "Open an owned car in the garage and review the workshop quotes. Each completed repair spends dealership cash, improves the car’s condition and increases its cost basis."),
        MotiveHandbookEntry(title: "List and sell", symbol: "tag", detail: "Set an asking price and review the buyer’s offer. Later trading days bring more opportunities. Accept an offer to transfer the car and record the sale."),
        MotiveHandbookEntry(title: "Read the ledger", symbol: "chart.bar", detail: "Cash shows the money you can spend now. Stock value represents cars you still own. A sale’s realized profit is its selling price less its purchase price and completed repairs."),
        MotiveHandbookEntry(title: "Keep trading offline", symbol: "waveform.path.ecg", detail: "Your dealership saves on this iPhone. The market feed supplies buyer demand by specialty. A cached edition or local forecast keeps trading available between connections.")
    ]
    var body: some View {
        MotiveOfficePage(title: "Dealer handbook", section: "Field guide") {
            VStack(spacing: 0) {
                ForEach(entries) { entry in
                    Button { toggle(entry) } label: {
                        HStack(spacing: 12) {
                            Image(systemName: entry.symbol).frame(width: 24).foregroundStyle(MotiveInk.orange)
                            Text(entry.title).font(MotiveType.body(18, .semibold))
                            Spacer()
                            Image(systemName: expanded == entry.id ? "minus" : "plus").font(.system(size: 13))
                        }.padding(.vertical, 16).contentShape(Rectangle())
                    }.buttonStyle(.plain)
                    if expanded == entry.id {
                        Text(entry.detail).font(MotiveType.body(16)).foregroundStyle(MotiveInk.muted)
                            .frame(maxWidth: .infinity, alignment: .leading).padding(.bottom, 15)
                    }
                    Divider()
                }
            }
        }
    }

    private func toggle(_ entry: MotiveHandbookEntry) {
        withAnimation(.easeOut(duration: 0.18)) { expanded = expanded == entry.id ? nil : entry.id }
    }
}

struct MotiveMarginWorksheet: View {
    @EnvironmentObject private var dealer: MotiveDealership
    @State private var purchase = ""
    @State private var repairs = ""
    @State private var sale = ""
    @FocusState private var editing: Bool
    private var basis: Int { amount(purchase) + amount(repairs) }
    private var result: Int { amount(sale) - basis }

    var body: some View {
        MotiveOfficePage(title: "Deal calculator", section: "Pricing worksheet") {
            VStack(alignment: .leading, spacing: 16) {
                if !dealer.state.garage.isEmpty { garagePicker() }
                input("Purchase price", value: $purchase)
                input("Repair budget", value: $repairs)
                input("Expected sale", value: $sale)
                VStack(spacing: 10) {
                    resultRow("Break-even price", amount: MotiveFormat.money(basis))
                    Divider()
                    resultRow("Estimated profit", amount: MotiveFormat.money(result))
                    resultRow("Profit margin", amount: marginLabel())
                }.padding(16).background(MotiveInk.studio)
            }
        }.toolbar {
            ToolbarItemGroup(placement: .keyboard) { Spacer(); Button("Done") { editing = false } }
        }
    }

    private func amount(_ input: String) -> Int { Int(input) ?? 0 }

    private func marginLabel() -> String {
        guard amount(sale) > 0 else { return "—" }
        return String(format: "%.1f%%", Double(result) * 100 / Double(amount(sale)))
    }

    private func resultRow(_ label: String, amount: String) -> some View {
        HStack {
            Text(label).font(MotiveType.body(16, .semibold))
            Spacer()
            Text(amount).font(MotiveType.mono(14))
        }
    }

    private func garagePicker() -> some View {
        Menu {
            ForEach(dealer.state.garage) { car in
                Button(car.name + " · " + MotiveFormat.lot(car.id)) { fill(from: car) }
            }
        } label: {
            Label("Use a garage vehicle", systemImage: "car.side").font(MotiveType.body(17, .semibold))
                .foregroundStyle(MotiveInk.orange)
        }
    }

    private func fill(from car: MotiveCar) {
        purchase = String(car.paidPrice)
        repairs = String(car.repairSpend)
        sale = String(car.listPrice ?? car.marketValue)
        editing = false
    }

    private func input(_ label: String, value: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            MotiveKicker(title: label)
            HStack {
                Text("$").foregroundStyle(MotiveInk.muted)
                TextField("0", text: value).keyboardType(.numberPad).focused($editing)
                    .accessibilityLabel(label)
                    .onChange(of: value.wrappedValue) { _, updated in
                        let cleaned = String(updated.filter { $0.isASCII && $0.isNumber }.prefix(9))
                        if updated != cleaned { value.wrappedValue = cleaned }
                    }
            }.font(MotiveType.mono(17)).padding(12)
                .overlay(RoundedRectangle(cornerRadius: 3).strokeBorder(MotiveInk.line))
        }
    }
}
