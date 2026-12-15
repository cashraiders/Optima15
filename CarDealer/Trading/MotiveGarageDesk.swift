import SwiftUI

struct MotiveGarageDesk: View {
    @EnvironmentObject private var store: MotiveDealership
    let openMarket: () -> Void
    @State private var filter = MotiveDeskFilter.all
    @State private var selectedAsset: MotiveGarageAsset?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 19) {
                heading()
                inventoryTotals()
                if store.state.garage.isEmpty {
                    firstAcquisition()
                } else {
                    MotiveDeskTabs(choices: MotiveDeskFilter.allCases, selected: $filter, label: { $0.rawValue })
                    inventoryList()
                    MotiveDeskStyle.action("Source another vehicle", symbol: "arrow.up.right", style: .secondary, action: openMarket)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 28)
        }
        .sheet(item: $selectedAsset) { selected in
            MotiveVehicleDesk(vehicleID: selected.id)
                .presentationDragIndicator(.visible)
        }
    }

    private func heading() -> some View {
        VStack(alignment: .leading, spacing: 1) {
            HStack(spacing: 6) {
                Rectangle().fill(MotiveInk.orange).frame(width: 14, height: 2)
                MotiveKicker(title: "Inventory")
            }
            MotiveDeskStyle.title("My garage", size: 46)
        }
    }

    private func inventoryTotals() -> some View {
        HStack(spacing: 12) {
            metricTile("In stock", value: MotiveFormat.count(store.state.garage.count))
            divider()
            metricTile("Listed", value: MotiveFormat.count(store.state.garage.filter { $0.listPrice != nil }.count))
            divider()
            metricTile("Invested", value: MotiveFormat.money(store.state.garage.reduce(0) { $0 + $1.costBasis }))
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 14)
        .background(MotiveInk.studio)
    }

    private func metricTile(_ caption: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            MotiveKicker(title: caption)
            Text(value).font(MotiveType.display(28))
                .lineLimit(1).minimumScaleFactor(0.65)
                .foregroundStyle(MotiveInk.dark)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private func divider() -> some View {
        Rectangle().fill(MotiveInk.line).frame(width: 1, height: 32)
    }

    private func firstAcquisition() -> some View {
        VStack(alignment: .leading, spacing: 10) {
            MotiveDeskStyle.title("Your first acquisition", size: 29)
            MotiveDeskStyle.bodyCopy("Purchase a vehicle to open its work order. Your garage tracks inspections, repairs and live buyer offers.")
            if let prospect = prospectiveVehicle() {
                Button { selectedAsset = MotiveGarageAsset(id: prospect.id) } label: {
                    sourcingPreview(prospect)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("View available " + prospect.name)
                .padding(.vertical, 5)
            }
            MotiveDeskStyle.action("Browse market", symbol: "arrow.up.right", action: openMarket)
        }
    }

    private func prospectiveVehicle() -> MotiveCar? {
        store.state.market.first { $0.specialty == store.state.specialty && $0.currentAsk <= store.state.cash }
            ?? store.state.market.first { $0.currentAsk <= store.state.cash }
    }

    private func sourcingPreview(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            MotivePhoto(asset: car.imageName)
                .aspectRatio(2.15, contentMode: .fit)
                .overlay(alignment: .topLeading) {
                    MotiveDeskStyle.label("Available on market", color: MotiveInk.dark, size: 9)
                        .padding(.vertical, 5).padding(.horizontal, 8)
                        .background(MotiveInk.paper.opacity(0.92)).padding(10)
                }
            HStack(alignment: .center, spacing: 8) {
                VStack(alignment: .leading, spacing: 3) {
                    MotiveDeskStyle.label("\(String(car.year))  /  \(car.specialty.title)", size: 9)
                    MotiveDeskStyle.title(car.name, size: 24)
                }
                Spacer()
                Text(MotiveFormat.money(car.currentAsk)).font(MotiveType.body(15, .semibold))
                Image(systemName: "arrow.up.right").font(.system(size: 12, weight: .bold)).foregroundStyle(MotiveInk.orange)
            }
            .padding(12)
        }
        .overlay { Rectangle().strokeBorder(MotiveInk.line, lineWidth: 1) }
        .contentShape(Rectangle())
    }

    @ViewBuilder private func inventoryList() -> some View {
        let cars = store.state.garage.filter(filter.includes)
        if cars.isEmpty {
            MotiveBlankSlate(icon: "car.side", title: filter.emptyTitle(), message: filter.emptyMessage(), actionTitle: "Show all stock") {
                filter = .all
            }
        } else {
            VStack(alignment: .leading, spacing: 16) {
                ForEach(cars) { car in
                    Button { selectedAsset = MotiveGarageAsset(id: car.id) } label: {
                        stockCard(car)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func stockCard(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack(alignment: .topTrailing) {
                MotivePhoto(asset: car.imageName)
                    .aspectRatio(2.6, contentMode: .fit)
                MotiveDeskStyle.badge(car.listPrice == nil ? "Workshop" : "For sale", active: true)
                    .background(MotiveInk.paper)
                    .padding(9)
            }
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline) {
                    MotiveDeskStyle.label("\(String(car.year))  /  \(car.specialty.title)")
                    Spacer()
                    MotiveDeskStyle.label(MotiveFormat.lot(car.id))
                }
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    MotiveDeskStyle.title(car.name, size: 29)
                    Spacer(minLength: 3)
                    Image(systemName: "arrow.up.right").font(.system(size: 15, weight: .semibold)).foregroundStyle(MotiveInk.orange)
                }
                MotiveDeskStyle.rule()
                if let offer = car.buyerOffer {
                    MotiveDeskStyle.tableRow("Current buyer offer", MotiveFormat.money(offer))
                } else {
                    MotiveDeskStyle.tableRow("Total invested", MotiveFormat.money(car.costBasis))
                }
            }
            .padding(.horizontal, 12)
        }
        .overlay { Rectangle().strokeBorder(MotiveInk.line, lineWidth: 1) }
        .contentShape(Rectangle())
    }
}

private struct MotiveGarageAsset: Identifiable {
    let id: String
}
