import SwiftUI

enum MotiveDeskTab: String, CaseIterable, Identifiable {
    case market = "Market"
    case garage = "Garage"
    case ledger = "Ledger"
    case settings = "Settings"

    var id: Self { self }

    var symbol: String {
        switch self {
        case .market: "storefront"
        case .garage: "car.side"
        case .ledger: "chart.bar.xaxis"
        case .settings: "gearshape"
        }
    }
}

enum MotiveDeskRoute: Identifiable {
    case file(String), bookmarks, calendar
    var id: String {
        switch self {
        case .file(let id): "vehicle-" + id
        case .bookmarks: "bookmarks"
        case .calendar: "calendar"
        }
    }
}

struct MotiveDealershipWindow: View {
    @EnvironmentObject private var dealer: MotiveDealership
    @EnvironmentObject private var wire: MotiveMarketWire
    @Environment(\.scenePhase) private var phase
    @AppStorage("lotline.induction.completed.v1") private var inducted = false
    @State private var starting = true
    @State private var replaying = false
    @State private var tab = MotiveDeskTab.market
    @State private var route: MotiveDeskRoute?

    var body: some View {
        Group {
            if starting {
                MotiveStartingPlate()
            } else if !inducted || replaying {
                MotiveInduction(initial: dealer.state.specialty, isReplay: replaying, finish: finishInduction)
            } else {
                office()
            }
        }
        .font(MotiveType.body(16))
        .foregroundStyle(MotiveInk.dark)
        .task {
            do {
                try await Task.sleep(for: .milliseconds(880))
                starting = false
            } catch {}
        }
        .task(id: phase) {
            if phase == .active {
                await wire.run { pulse in
                    dealer.applyMarketPulse(budget: pulse.budget, sport: pulse.sport, collector: pulse.collector)
                }
            }
        }
        .sheet(item: $route) { destination in routeView(destination) }
    }

    private func finishInduction() {
        inducted = true
        replaying = false
    }

    private func office() -> some View {
        VStack(spacing: 0) {
            masthead()
            Group {
                switch tab {
                case .market: MotiveMarketFloor(open: openFile)
                case .garage: MotiveGarageDesk(openMarket: goToMarket)
                case .ledger: MotiveFinanceDesk()
                case .settings: MotiveSettingsDesk { replaying = true }
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
            dock()
        }.background(MotiveInk.paper)
    }

    private func masthead() -> some View {
        HStack(spacing: 8) {
            MotiveWordmark()
            Spacer()
            Button { route = .calendar } label: {
                HStack(spacing: 6) {
                    Circle().fill(MotiveInk.orange).frame(width: 6, height: 6)
                    Text(MotiveFormat.day(dealer.state.day)).font(MotiveType.mono(11)).tracking(0.35)
                }.padding(.horizontal, 10).frame(height: 27)
                    .background(MotiveInk.studio).clipShape(RoundedRectangle(cornerRadius: 3))
                    .padding(.vertical, 7).contentShape(Rectangle())
            }.buttonStyle(.plain).accessibilityLabel("Trading day " + String(dealer.state.day))
            Button { route = .bookmarks } label: {
                Image(systemName: "bookmark").font(.system(size: 17, weight: .medium))
                    .overlay(alignment: .topTrailing) {
                        if !dealer.state.favorites.isEmpty {
                            Circle().fill(MotiveInk.orange).frame(width: 6, height: 6).offset(x: 4, y: -2)
                        }
                    }.frame(width: 34, height: 40)
            }.buttonStyle(.plain).accessibilityLabel("Watchlist")
        }
        .padding(.leading, 20).padding(.trailing, 15).frame(minHeight: 55)
        .overlay(alignment: .bottom) { Rectangle().fill(MotiveInk.line).frame(height: 1) }
    }

    private func dock() -> some View {
        HStack(spacing: 0) {
            ForEach(MotiveDeskTab.allCases) { item in
                Button { tab = item } label: {
                    VStack(spacing: 4) {
                        Image(systemName: item.symbol)
                            .symbolVariant(tab == item ? .fill : .none)
                            .font(.system(size: 19, weight: tab == item ? .semibold : .regular))
                            .frame(height: 22)
                        Text(item.rawValue).font(MotiveType.mono(10))
                    }.foregroundStyle(tab == item ? MotiveInk.orange : MotiveInk.muted)
                        .padding(.top, 12).padding(.bottom, 5)
                        .frame(maxWidth: .infinity).contentShape(Rectangle())
                        .overlay(alignment: .top) {
                            if item == tab { Rectangle().fill(MotiveInk.orange).frame(width: 25, height: 2) }
                        }
                }.buttonStyle(.plain).accessibilityIdentifier("tab-" + item.rawValue)
                    .accessibilityAddTraits(tab == item ? .isSelected : [])
            }
        }.background(.white).overlay(alignment: .top) {
            Rectangle().fill(MotiveInk.line).frame(height: 0.6)
        }
    }

    @ViewBuilder private func routeView(_ route: MotiveDeskRoute) -> some View {
        switch route {
        case .file(let id): MotiveVehicleDesk(vehicleID: id)
        case .bookmarks: MotiveWatchlistPage(goToMarket: goToMarket)
        case .calendar: MotiveDayBriefing().presentationDetents([.medium, .large])
        }
    }

    private func openFile(_ id: String) { route = .file(id) }
    private func goToMarket() { route = nil; tab = .market }
}

struct MotiveWatchlistPage: View {
    @EnvironmentObject private var dealer: MotiveDealership
    @State private var detail: MotiveDeskRoute?
    var goToMarket: () -> Void
    private var saved: [MotiveCar] { dealer.state.market.filter { dealer.state.favorites.contains($0.id) } }

    var body: some View {
        MotiveOfficePage(title: "Watchlist", section: "Market research") {
            if saved.isEmpty {
                MotiveBlankSlate(icon: "bookmark", title: "No saved lots",
                                 message: "Tap the bookmark on a vehicle to track it while it’s on the market.",
                                 actionTitle: "Browse the market", action: goToMarket)
            } else {
                VStack(spacing: 0) {
                    ForEach(saved) { car in
                        MotiveListingRow(car: car) { detail = .file(car.id) }
                    }
                }
            }
        }
        .sheet(item: $detail) { route in
            if case .file(let id) = route { MotiveVehicleDesk(vehicleID: id) }
        }
    }
}

struct MotiveDayBriefing: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var dealer: MotiveDealership
    var body: some View {
        MotiveOfficePage(title: "Trading day " + MotiveFormat.count(dealer.state.day), section: "Market bulletin") {
            VStack(alignment: .leading, spacing: 16) {
                Text(dealer.state.marketHeadline).font(MotiveType.body(19, .semibold))
                ForEach(MotiveSpecialty.allCases) { segment in
                    HStack {
                        Text(segment.title + " demand").font(MotiveType.body(16))
                        Spacer()
                        let number = dealer.state.demand(for: segment)
                        Text((number > 0 ? "+" : "") + String(number) + "%").font(MotiveType.mono(14))
                    }
                    Divider()
                }
                Text("Opening the next day refreshes the market and brings new offers for listed vehicles.")
                    .font(MotiveType.body(15)).foregroundStyle(MotiveInk.muted)
                MotiveMainButton(title: "Start next day", symbol: "arrow.right") {
                    dealer.advanceDay()
                    dismiss()
                }
            }
        }
    }
}
