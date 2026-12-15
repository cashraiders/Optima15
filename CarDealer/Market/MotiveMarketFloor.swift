import SwiftUI

enum MotiveLotOrder: String, CaseIterable, Identifiable {
    case board = "Market order"
    case low = "Lowest asking price"
    case fresh = "Lowest mileage"
    case condition = "Best condition"
    var id: Self { self }

    func arrange(_ listings: [MotiveCar]) -> [MotiveCar] {
        switch self {
        case .board: return listings
        case .low: return listings.sorted { $0.currentAsk < $1.currentAsk }
        case .fresh: return listings.sorted { $0.mileage < $1.mileage }
        case .condition: return listings.sorted { $0.condition > $1.condition }
        }
    }
}

struct MotiveMarketFloor: View {
    @EnvironmentObject private var dealer: MotiveDealership
    @State private var segment: MotiveSpecialty?
    @State private var order = MotiveLotOrder.board
    @State private var search = ""
    @FocusState private var searchFocused: Bool
    @State private var searching = false
    @State private var nextDayPrompt = false
    let open: (String) -> Void

    private var filtered: [MotiveCar] {
        let term = search.trimmingCharacters(in: .whitespacesAndNewlines)
        let result = dealer.state.market.filter { car in
            (segment == nil || car.specialty == segment) && (term.isEmpty || matches(car, query: term))
        }
        return order.arrange(result)
    }

    var body: some View {
        ScrollViewReader { reader in
            marketBoard()
                .onChange(of: searching) { _, opened in
                    guard opened else { return }
                    withAnimation(.easeOut(duration: 0.18)) { reader.scrollTo("marketSearchField", anchor: .top) }
                    searchFocused = true
                }
        }
    }

    private func marketBoard() -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                marketTitle().padding(.top, 20)
                categoryStrip().padding(.top, 17)
                if searching { searchField().padding(.top, 12).id("marketSearchField") }
                if let featured = filtered.first {
                    MotiveFeaturedCard(car: featured, saved: dealer.state.favorites.contains(featured.id),
                                       open: { open(featured.id) }, save: { dealer.toggleFavorite(featured.id) })
                        .padding(.top, 16)
                    listingsTitle(count: max(0, filtered.count - 1)).padding(.top, 21).padding(.bottom, 5)
                    if filtered.count > 1 {
                        ForEach(filtered.dropFirst()) { car in
                            MotiveListingRow(car: car, open: { open(car.id) })
                        }
                    } else {
                        Text("The featured vehicle is the only matching listing.").font(MotiveType.body(15))
                            .foregroundStyle(MotiveInk.muted).padding(.vertical, 16)
                    }
                } else {
                    listingsTitle(count: 0).padding(.top, 16)
                    MotiveBlankSlate(icon: "magnifyingglass", title: "No matching lots",
                                     message: "Try a different search or open the next trading day.",
                                     actionTitle: dealer.state.market.isEmpty ? "Next trading day" : "Clear filters",
                                     action: recoverListings)
                        .padding(.top, 10)
                }
                nextDayButton().padding(.top, 21)
            }
            .padding(.horizontal, 20).padding(.bottom, 28)
        }
        .scrollDismissesKeyboard(.interactively)
        .alert("Open the next trading day?", isPresented: $nextDayPrompt) {
            Button("Next day") { dealer.advanceDay() }
            Button("Cancel", role: .cancel) {}
        } message: { Text("The market refreshes and buyers review your listed cars.") }
    }

    private func matches(_ car: MotiveCar, query: String) -> Bool {
        [car.name, String(car.year), car.bodyStyle, car.gearbox, car.location, car.specialty.title]
            .contains { $0.localizedCaseInsensitiveContains(query) }
    }

    private func recoverListings() {
        if dealer.state.market.isEmpty { nextDayPrompt = true }
        else { search = ""; segment = nil }
    }

    @ViewBuilder private func marketTitle() -> some View {
        HStack(alignment: .bottom, spacing: 8) {
            VStack(alignment: .leading, spacing: 1) {
                HStack(spacing: 6) {
                    Rectangle().fill(MotiveInk.orange).frame(width: 14, height: 2)
                    MotiveKicker(title: "Acquisitions", color: MotiveInk.muted)
                }
                Text("Market floor").font(MotiveType.display(46)).tracking(-1.1).lineLimit(1).minimumScaleFactor(0.68)
            }
            Spacer(minLength: 2)
            VStack(alignment: .trailing, spacing: 1) {
                MotiveKicker(title: "Available cash")
                Text(MotiveFormat.money(dealer.state.cash)).font(MotiveType.display(28))
                    .monospacedDigit().foregroundStyle(MotiveInk.dark)
            }.padding(.bottom, 3)
        }.accessibilityElement(children: .combine)
    }

    private func categoryStrip() -> some View {
        ScrollView(.horizontal) {
            HStack(spacing: 7) {
                chip("All lots", selection: nil)
                chip("Budget", selection: .budget)
                chip("Sports", selection: .sport)
                chip("Collector", selection: .collector)
            }
        }.scrollIndicators(.hidden)
    }

    private func chip(_ title: String, selection: MotiveSpecialty?) -> some View {
        let active = segment == selection
        return Button {
            withAnimation(.easeOut(duration: 0.18)) { segment = selection }
        } label: {
            HStack(spacing: 5) {
                if active { Circle().fill(MotiveInk.orange).frame(width: 6, height: 6) }
                Text(title).font(MotiveType.body(15, .semibold)).fixedSize()
            }
            .padding(.horizontal, 12).frame(minHeight: 34)
            .foregroundStyle(active ? .white : MotiveInk.dark)
            .background(active ? MotiveInk.dark : MotiveInk.paper)
            .clipShape(Capsule())
            .overlay(Capsule().strokeBorder(active ? MotiveInk.dark : MotiveInk.line))
        }.buttonStyle(.plain)
        .accessibilityAddTraits(active ? .isSelected : [])
    }

    private func searchField() -> some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass").foregroundStyle(MotiveInk.muted)
            TextField("Model, year, or location", text: $search)
                .focused($searchFocused).submitLabel(.search)
                .onSubmit { searchFocused = false }
                .font(MotiveType.body(16)).autocorrectionDisabled().textInputAutocapitalization(.never)
            Button { search = ""; searching = false } label: {
                Image(systemName: "xmark.circle.fill").foregroundStyle(MotiveInk.muted).padding(5)
            }.accessibilityLabel("Close search")
        }
        .padding(.horizontal, 12).frame(height: 44).background(MotiveInk.studio)
    }

    private func listingsTitle(count: Int) -> some View {
        HStack(spacing: 9) {
            Text("Other listings").font(MotiveType.display(29)).tracking(-0.4)
            Text(MotiveFormat.count(count)).font(MotiveType.mono(10))
                .padding(.horizontal, 6).padding(.vertical, 3)
                .foregroundStyle(MotiveInk.muted).background(MotiveInk.studio)
            Spacer()
            Button {
                withAnimation { searching.toggle(); if !searching { search = "" } }
            } label: {
                Image(systemName: "magnifyingglass").frame(width: 32, height: 40)
            }.accessibilityLabel("Search listings")
            Menu {
                Picker("Sort listings", selection: $order) {
                    ForEach(MotiveLotOrder.allCases) { item in Text(item.rawValue).tag(item) }
                }
            } label: {
                Image(systemName: "slider.horizontal.3").frame(width: 32, height: 40)
            }.accessibilityLabel("Sort listings")
        }
        .font(.system(size: 16, weight: .medium)).foregroundStyle(MotiveInk.dark)
    }

    private func nextDayButton() -> some View {
        Button { nextDayPrompt = true } label: {
            HStack {
                Image(systemName: "calendar.badge.clock")
                Text("Next trading day").font(MotiveType.body(16, .semibold))
                Spacer()
                Image(systemName: "arrow.right")
            }.padding(14).foregroundStyle(MotiveInk.dark)
                .overlay(Rectangle().strokeBorder(MotiveInk.line))
        }.buttonStyle(.plain)
    }
}

struct MotiveFeaturedCard: View {
    let car: MotiveCar
    let saved: Bool
    var open: () -> Void
    var save: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .top) {
                Button(action: open) {
                    MotivePhoto(asset: car.imageName)
                        .aspectRatio(1.94, contentMode: .fit)
                }.buttonStyle(.plain).accessibilityLabel("Open " + car.name)
                HStack(alignment: .top) {
                    HStack(spacing: 6) {
                        Image(systemName: "star.fill").font(.system(size: 9))
                            .foregroundStyle(MotiveInk.orange)
                        Text("FEATURED LOT").font(MotiveType.mono(10)).tracking(0.7)
                    }
                    .foregroundStyle(.white).padding(.vertical, 6).padding(.horizontal, 9)
                    .background(MotiveInk.dark).clipShape(RoundedRectangle(cornerRadius: 2))
                    Spacer()
                    Button(action: save) {
                        Image(systemName: saved ? "bookmark.fill" : "bookmark")
                            .font(.system(size: 15, weight: .medium))
                            .frame(width: 33, height: 33).foregroundStyle(saved ? MotiveInk.orange : MotiveInk.dark)
                            .background(.white.opacity(0.96))
                            .clipShape(RoundedRectangle(cornerRadius: 3))
                    }.buttonStyle(.plain)
                        .accessibilityLabel(saved ? "Remove from watchlist" : "Add to watchlist")
                }.padding(11)
            }
            Button(action: open) {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 7) {
                        MotiveKicker(title: car.specialty.title, color: MotiveInk.orange)
                        Rectangle().fill(MotiveInk.line).frame(width: 14, height: 1)
                        Text(MotiveFormat.lot(car.id)).font(MotiveType.mono(10)).foregroundStyle(MotiveInk.muted)
                        Spacer()
                        MotiveKicker(title: "Asking price")
                    }
                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Text(car.name).font(MotiveType.display(33)).tracking(-0.5).lineLimit(1).minimumScaleFactor(0.67)
                        Spacer(minLength: 2)
                        Text(MotiveFormat.money(car.currentAsk)).font(MotiveType.display(27)).monospacedDigit()
                    }
                    HStack(spacing: 6) {
                        Text(String(car.year))
                        dot()
                        Text(MotiveFormat.number(car.mileage) + " mi")
                        dot()
                        Text(car.gearbox)
                        Spacer()
                        Image(systemName: "arrow.up.right").font(.system(size: 13, weight: .bold)).foregroundStyle(MotiveInk.orange)
                    }.font(MotiveType.mono(10)).foregroundStyle(MotiveInk.muted)
                }.padding(.horizontal, 14).padding(.vertical, 12).contentShape(Rectangle())
            }.buttonStyle(.plain)
        }
        .background(.white).clipShape(RoundedRectangle(cornerRadius: 5))
        .overlay(RoundedRectangle(cornerRadius: 5).strokeBorder(MotiveInk.line).allowsHitTesting(false))
        .accessibilityIdentifier("marketFeaturedLot")
    }

    private func dot() -> some View {
        Circle().fill(MotiveInk.muted.opacity(0.52)).frame(width: 2, height: 2)
    }
}

struct MotiveListingRow: View {
    let car: MotiveCar
    var open: () -> Void
    var body: some View {
        VStack(spacing: 0) {
            Rectangle().fill(MotiveInk.line).frame(height: 1)
            Button(action: open) {
                HStack(spacing: 12) {
                    MotivePhoto(asset: car.imageName).frame(width: 94, height: 64)
                        .clipShape(RoundedRectangle(cornerRadius: 3))
                    VStack(alignment: .leading, spacing: 3) {
                        Text(car.name).font(MotiveType.display(23)).lineLimit(1).minimumScaleFactor(0.75)
                        Text(String(car.year) + "  ·  " + MotiveFormat.number(car.mileage) + " mi")
                            .font(MotiveType.mono(10)).foregroundStyle(MotiveInk.muted)
                    }
                    Spacer(minLength: 2)
                    Text(MotiveFormat.money(car.currentAsk)).font(MotiveType.body(16, .semibold)).fixedSize()
                }.contentShape(Rectangle()).padding(.vertical, 10)
            }.buttonStyle(.plain)
        }.accessibilityElement(children: .combine)
    }
}
