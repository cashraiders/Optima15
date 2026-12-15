import SwiftUI

enum MotiveLedgerTab: String, CaseIterable {
    case activity = "Transactions"
    case sales = "Closed sales"
}

enum MotiveBookFilter: String, CaseIterable {
    case all = "All entries"
    case credits = "Money in"
    case debits = "Money out"

    func includes(_ entry: MotiveEntry) -> Bool {
        switch self {
        case .all: true
        case .credits: entry.amount > 0
        case .debits: entry.amount < 0
        }
    }
}

struct MotiveFinanceDesk: View {
    @EnvironmentObject private var store: MotiveDealership
    @State private var page = MotiveLedgerTab.activity
    @State private var filter = MotiveBookFilter.all
    @State private var selectedSale: MotiveSale?
    @State private var advancePrompt = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 19) {
                heading()
                capitalPanel()
                performanceStrip()
                MotiveDeskTabs(choices: MotiveLedgerTab.allCases, selected: $page, label: { $0.rawValue })
                switch page {
                case .activity: journal()
                case .sales: salesHistory()
                }
                MotiveDeskStyle.action("Next trading day", symbol: "calendar.badge.clock", style: .secondary) {
                    advancePrompt = true
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 28)
        }
        .sheet(item: $selectedSale) { sale in
            MotiveClosedSaleSheet(sale: sale)
                .presentationDragIndicator(.visible)
        }
        .alert("Open the next trading day?", isPresented: $advancePrompt) {
            Button("Next day") { store.advanceDay() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Available lots refresh and buyers submit new offers on vehicles listed for sale.")
        }
    }

    private func heading() -> some View {
        VStack(alignment: .leading, spacing: 1) {
            HStack(spacing: 6) {
                Rectangle().fill(MotiveInk.orange).frame(width: 14, height: 2)
                MotiveKicker(title: "Dealership accounts")
            }
            MotiveDeskStyle.title("Trading ledger", size: 46)
        }
    }

    private func capitalPanel() -> some View {
        let cash = store.state.cash
        let inventory = store.state.garage.reduce(0) { $0 + $1.costBasis }
        return VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                MotiveDeskStyle.label("Operating balance", color: .white.opacity(0.8))
                Spacer()
                Image(systemName: "building.columns")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(MotiveInk.orange)
                    .accessibilityHidden(true)
            }
            Text(MotiveFormat.money(cash))
                .font(MotiveType.display(48))
                .foregroundStyle(.white)
                .minimumScaleFactor(0.6)
                .lineLimit(1)
            allocationBar(cash: cash, inventory: inventory)
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                allocationLabel("Cash", value: cash, color: MotiveInk.orange)
                Spacer(minLength: 3)
                allocationLabel("Stock at cost", value: inventory, color: Color.white.opacity(0.75))
            }
        }
        .padding(17)
        .background(MotiveInk.dark)
    }

    private func allocationBar(cash: Int, inventory: Int) -> some View {
        GeometryReader { geo in
            let total = max(1, cash + inventory)
            let proportion = min(1, max(0, CGFloat(cash) / CGFloat(total)))
            ZStack(alignment: .leading) {
                Rectangle().fill(Color.white.opacity(0.75))
                Rectangle().fill(MotiveInk.orange).frame(width: geo.size.width * proportion)
            }
        }
        .frame(height: 5)
        .accessibilityHidden(true)
    }

    private func allocationLabel(_ title: String, value: Int, color: Color) -> some View {
        HStack(spacing: 5) {
            Rectangle().fill(color).frame(width: 5, height: 5)
            Text(title + " " + MotiveFormat.money(value))
                .font(MotiveType.mono(9))
                .foregroundStyle(.white.opacity(0.9))
        }
        .accessibilityElement(children: .combine)
    }

    private func performanceStrip() -> some View {
        HStack(alignment: .top, spacing: 8) {
            MotiveDeskStyle.metric("Realized P&L", MotiveDeskStyle.signedAmount(store.totalProfit))
            MotiveDeskStyle.metric("Stock value", MotiveFormat.money(store.stockValue))
            MotiveDeskStyle.metric("Sales closed", MotiveFormat.count(store.state.sales.count))
        }
        .padding(.top, 2)
    }

    private func journal() -> some View {
        let entries = store.state.entries.filter(filter.includes)
        return VStack(alignment: .leading, spacing: 0) {
            HStack {
                MotiveDeskStyle.title("Cash journal", size: 27)
                Spacer()
                Menu {
                    Picker("Filter transactions", selection: $filter) {
                        ForEach(MotiveBookFilter.allCases, id: \.self) { item in
                            Text(item.rawValue).tag(item)
                        }
                    }
                } label: {
                    HStack(spacing: 5) {
                        Text(filter.rawValue).font(MotiveType.body(13, .semibold))
                        Image(systemName: "chevron.down").font(.system(size: 9, weight: .semibold))
                    }
                    .foregroundStyle(MotiveInk.dark)
                    .frame(minHeight: 44)
                }
                .accessibilityLabel("Filter transactions, " + filter.rawValue)
            }
            if entries.isEmpty {
                journalEmpty()
            } else {
                ForEach(entries) { entry in
                    MotiveDeskStyle.rule()
                    journalEntry(entry)
                }
            }
        }
    }

    private func journalEmpty() -> some View {
        Text(filter == .debits ? "Purchases and repairs will appear here as money out." : "Entries matching this filter will appear here.")
            .font(MotiveType.body(14))
            .foregroundStyle(MotiveInk.muted)
            .padding(.vertical, 16)
    }

    private func journalEntry(_ entry: MotiveEntry) -> some View {
        HStack(spacing: 11) {
            Image(systemName: entry.amount < 0 ? "arrow.up.right" : "arrow.down.left")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(entry.amount < 0 ? MotiveInk.dark : MotiveInk.orange)
                .frame(width: 32, height: 32)
                .background(MotiveInk.studio)
            VStack(alignment: .leading, spacing: 3) {
                MotiveDeskStyle.label(MotiveFormat.day(entry.day), size: 9)
                Text(entry.title)
                    .font(MotiveType.body(15, .medium))
                    .foregroundStyle(MotiveInk.dark)
            }
            Spacer(minLength: 3)
            Text(MotiveDeskStyle.signedAmount(entry.amount))
                .font(MotiveType.mono(12))
                .foregroundStyle(MotiveInk.dark)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .layoutPriority(1)
        }
        .padding(.vertical, 12)
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder private func salesHistory() -> some View {
        if store.state.sales.isEmpty {
            VStack(alignment: .leading, spacing: 9) {
                MotiveDeskStyle.title("No closed sales yet", size: 27)
                MotiveDeskStyle.bodyCopy("Accepted buyer offers create a permanent sale record with the buyer, cost basis and realized profit.")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16).background(MotiveInk.studio)
        } else {
            VStack(alignment: .leading, spacing: 0) {
                MotiveDeskStyle.section("Sale records", trailing: MotiveFormat.count(store.state.sales.count))
                    .padding(.bottom, 10)
                ForEach(store.state.sales) { sale in
                    MotiveDeskStyle.rule()
                    Button { selectedSale = sale } label: { saleRow(sale) }
                        .buttonStyle(.plain)
                }
            }
        }
    }

    private func saleRow(_ sale: MotiveSale) -> some View {
        HStack(spacing: 10) {
            MotivePhoto(asset: sale.imageName)
                .frame(width: 66, height: 46).clipped()
            VStack(alignment: .leading, spacing: 4) {
                MotiveDeskStyle.label(MotiveFormat.day(sale.day), size: 9)
                Text(sale.name).font(MotiveType.body(15, .semibold)).foregroundStyle(MotiveInk.dark)
            }
            Spacer(minLength: 2)
            Text(MotiveDeskStyle.signedAmount(sale.profit))
                .font(MotiveType.mono(12)).foregroundStyle(MotiveInk.dark)
            Image(systemName: "chevron.right").font(.system(size: 10)).foregroundStyle(MotiveInk.muted)
        }
        .padding(.vertical, 11)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }
}

struct MotiveClosedSaleSheet: View {
    @Environment(\.dismiss) private var dismiss
    let sale: MotiveSale

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                MotiveDeskStyle.dialogHeader(MotiveFormat.day(sale.day) + "  /  Sale record", title: sale.name) { dismiss() }
                MotivePhoto(asset: sale.imageName).aspectRatio(2, contentMode: .fit)
                MotiveDeskStyle.tableRow("Buyer", sale.buyer)
                MotiveDeskStyle.rule()
                MotiveDeskStyle.tableRow("Sale proceeds", MotiveFormat.money(sale.price))
                MotiveDeskStyle.rule()
                MotiveDeskStyle.tableRow("Acquisition and repairs", MotiveFormat.money(sale.cost))
                MotiveDeskStyle.rule()
                MotiveDeskStyle.metric("Realized profit", MotiveDeskStyle.signedAmount(sale.profit))
            }
            .padding(20)
        }
        .background(MotiveInk.paper)
    }
}
