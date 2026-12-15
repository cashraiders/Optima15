import SwiftUI

enum MotiveDossierPage: String {
    case overview = "Overview"
    case condition = "Inspection"
    case workshop = "Workshop"
    case sale = "Sale listing"
}

enum MotiveVehicleAction: Identifiable {
    case bargain
    case buy
    case fix(MotiveFault)
    case publish
    case withdraw
    case sell

    var detents: Set<PresentationDetent> {
        switch self {
        case .bargain, .publish: [.large]
        case .buy, .fix, .withdraw, .sell: [.fraction(0.7), .large]
        }
    }

    var id: String {
        switch self {
        case .bargain: "bargain"
        case .buy: "buy"
        case let .fix(fault): "fix-" + fault.id
        case .publish: "publish"
        case .withdraw: "withdraw"
        case .sell: "sell"
        }
    }
}

struct MotiveVehicleDesk: View {
    @EnvironmentObject private var store: MotiveDealership
    @Environment(\.dismiss) private var dismiss
    let vehicleID: String
    @State private var page: MotiveDossierPage = .overview
    @State private var pendingAction: MotiveVehicleAction?
    @State private var confirmation = ""
    @State private var closedSale: MotiveSale?

    var body: some View {
        VStack(spacing: 0) {
            dossierBar()
            if !confirmation.isEmpty {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill").foregroundStyle(MotiveInk.orange)
                    Text(confirmation).font(MotiveType.body(14, .semibold))
                    Spacer(minLength: 0)
                    MotiveDeskStyle.iconButton("xmark", label: "Dismiss confirmation") { confirmation = "" }
                }
                .padding(.leading, 16)
                .padding(.trailing, 4)
                .background(MotiveInk.studio)
            }
            if let sale = closedSale {
                saleReceipt(sale)
            } else if let car = store.car(vehicleID) {
                dossierContent(car)
            } else {
                unavailableLot()
            }
        }
        .background(MotiveInk.paper)
        .foregroundStyle(MotiveInk.dark)
        .sheet(item: $pendingAction) { action in
            MotiveVehicleAgreement(vehicleID: vehicleID, action: action, completed: transactionCompleted)
                .presentationDragIndicator(.visible)
                .presentationDetents(action.detents)
        }
    }

    private func dossierBar() -> some View {
        HStack(spacing: 6) {
            MotiveDeskStyle.iconButton("chevron.left", label: "Close vehicle dossier") { dismiss() }
            MotiveDeskStyle.label(closedSale == nil ? "Vehicle dossier" : "Sale receipt", color: MotiveInk.dark)
            Spacer()
            if store.state.market.contains(where: { $0.id == vehicleID }) {
                let saved = store.state.favorites.contains(vehicleID)
                MotiveDeskStyle.iconButton(saved ? "bookmark.fill" : "bookmark", label: saved ? "Remove from saved vehicles" : "Save vehicle") {
                    store.toggleFavorite(vehicleID)
                }
                .foregroundStyle(saved ? MotiveInk.orange : MotiveInk.dark)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 4)
        .overlay(alignment: .bottom) { MotiveDeskStyle.rule() }
    }

    private func dossierContent(_ car: MotiveCar) -> some View {
        let owned = car.acquiredDay != nil
        let tabs: [MotiveDossierPage] = owned ? [.overview, .workshop, .sale] : [.overview, .condition]
        return VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    vehicleBanner(car, owned: owned)
                    vehicleHeading(car, owned: owned)
                    MotiveDeskTabs(choices: tabs, selected: $page, label: { $0.rawValue })
                    switch page {
                    case .overview: overviewPanel(car, owned: owned)
                    case .condition, .workshop: MotiveVehicleWorkshop(car: car, owned: owned) { pendingAction = .fix($0) }
                    case .sale: listingPanel(car)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 28)
            }
            if !owned { marketActions(car) }
            else if page != .sale { garageActions(car) }
        }
    }

    private func vehicleBanner(_ car: MotiveCar, owned: Bool) -> some View {
        MotivePhoto(asset: car.imageName)
            .frame(maxWidth: .infinity)
            .aspectRatio(1.95, contentMode: .fit)
            .clipped()
            .overlay(alignment: .topLeading) {
                MotiveDeskStyle.label(owned ? "Dealer stock" : car.specialty.title, color: MotiveInk.dark, size: 9)
                    .padding(.horizontal, 8).padding(.vertical, 5)
                    .background(MotiveInk.paper.opacity(0.94))
                    .padding(10)
            }
            .accessibilityLabel("Photograph of " + car.name)
    }

    private func vehicleHeading(_ car: MotiveCar, owned: Bool) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(alignment: .firstTextBaseline) {
                MotiveDeskStyle.label("\(String(car.year))  /  \(car.bodyStyle)", color: MotiveInk.orange)
                Spacer(minLength: 4)
                MotiveDeskStyle.label(MotiveFormat.lot(car.id))
            }
            MotiveDeskStyle.title(car.name.uppercased(), size: 41)
            HStack(spacing: 7) {
                Image(systemName: owned ? "building.2" : "mappin.and.ellipse").font(.system(size: 12))
                Text(owned ? "Acquired on day \(car.acquiredDay ?? store.state.day)" : car.location)
                    .font(MotiveType.body(13))
            }
            .foregroundStyle(MotiveInk.muted)
        }
    }

    private func overviewPanel(_ car: MotiveCar, owned: Bool) -> some View {
        VStack(alignment: .leading, spacing: 21) {
            HStack(alignment: .top, spacing: 14) {
                MotiveDeskStyle.metric(owned ? "Acquisition" : "Seller asks", MotiveDeskStyle.amount(owned ? car.paidPrice : car.currentAsk))
                MotiveDeskStyle.metric("Est. retail", MotiveDeskStyle.amount(car.marketValue))
                MotiveDeskStyle.metric("Condition", "\(car.condition)/100")
            }
            .padding(.vertical, 13)
            .overlay(alignment: .bottom) { MotiveDeskStyle.rule() }
            VStack(alignment: .leading, spacing: 8) {
                MotiveDeskStyle.section(owned ? "Vehicle background" : "Seller’s notes")
                MotiveDeskStyle.bodyCopy(car.story, size: 15)
                if !owned {
                    Text(car.seller)
                        .font(MotiveType.body(13, .semibold))
                        .foregroundStyle(MotiveInk.dark)
                }
            }
            specificationPanel(car)
        }
    }

    private func specificationPanel(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            MotiveDeskStyle.section("Specification sheet").padding(.bottom, 5)
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Odometer", MotiveFormat.number(car.mileage) + " mi")
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Transmission", car.gearbox)
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Body style", car.bodyStyle)
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Fuel", car.fuel)
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Segment", car.specialty.title)
        }
    }

    private func listingPanel(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            MotiveDeskStyle.section("Sales desk", trailing: car.listPrice == nil ? "Unlisted" : "Live listing")
            if let price = car.listPrice {
                HStack(spacing: 16) {
                    MotiveDeskStyle.metric("Your asking price", MotiveDeskStyle.amount(price))
                    MotiveDeskStyle.metric("Total invested", MotiveDeskStyle.amount(car.costBasis))
                }
                if let offer = car.buyerOffer {
                    buyerOfferPanel(car, offer: offer)
                }
                MotiveDeskStyle.action("Change asking price", symbol: "pencil", style: .secondary) { pendingAction = .publish }
                MotiveDeskStyle.action("Withdraw listing", symbol: "arrow.uturn.backward", style: .secondary) { pendingAction = .withdraw }
            } else {
                MotiveDeskStyle.bodyCopy("Set an asking price to open this vehicle to buyers. You can review each offer before closing the sale.")
                MotiveDeskStyle.tableRow("Total invested", MotiveDeskStyle.amount(car.costBasis))
                MotiveDeskStyle.action("List vehicle for sale", symbol: "arrow.up.right") { pendingAction = .publish }
            }
        }
    }

    private func buyerOfferPanel(_ car: MotiveCar, offer: Int) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            MotiveDeskStyle.label("Current buyer offer", color: MotiveInk.orange)
            MotiveDeskStyle.title(MotiveDeskStyle.amount(offer), size: 40)
            Text(car.buyerName ?? "Private buyer").font(MotiveType.body(14, .semibold))
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Result after costs", MotiveDeskStyle.signedAmount(offer - car.costBasis))
            MotiveDeskStyle.action("Review sale", symbol: "arrow.right") { pendingAction = .sell }
            MotiveDeskStyle.bodyCopy("Advance the trading day from the ledger to receive another offer.", size: 12)
        }
        .padding(16)
        .background(MotiveInk.studio)
    }

    private func marketActions(_ car: MotiveCar) -> some View {
        HStack(spacing: 8) {
            MotiveDeskStyle.action("Negotiate", symbol: "bubble.left.and.bubble.right", style: .secondary) { pendingAction = .bargain }
            MotiveDeskStyle.action("Buy " + MotiveDeskStyle.amount(car.currentAsk), symbol: "arrow.up.right") { pendingAction = .buy }
        }
        .padding(.horizontal, 16).padding(.vertical, 10)
        .overlay(alignment: .top) { MotiveDeskStyle.rule() }
    }

    private func garageActions(_ car: MotiveCar) -> some View {
        MotiveDeskStyle.action(car.listPrice == nil ? "Prepare sale listing" : "View sale listing", symbol: "arrow.right") {
            withAnimation { page = .sale }
        }
        .padding(.horizontal, 16).padding(.vertical, 10)
        .overlay(alignment: .top) { MotiveDeskStyle.rule() }
    }

    private func transactionCompleted(_ result: MotiveAgreementOutcome) {
        pendingAction = nil
        switch result {
        case .purchased:
            page = .workshop
            confirmation = "Purchase recorded. The vehicle is in your garage."
        case .repaired:
            page = .workshop
            confirmation = "Repair completed. The work order is up to date."
        case .listed:
            page = .sale
            confirmation = "Listing published. A buyer has submitted an offer."
        case .withdrawn:
            page = .sale
            confirmation = "Listing withdrawn. The workshop is open."
        case let .sold(sale):
            confirmation = ""
            closedSale = sale
        }
    }

    private func saleReceipt(_ sale: MotiveSale) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 17) {
                Image(systemName: "checkmark.seal.fill").font(.system(size: 38)).foregroundStyle(MotiveInk.orange)
                MotiveDeskStyle.label("Completed  /  Day \(sale.day)", color: MotiveInk.orange)
                MotiveDeskStyle.title("SALE CLOSED", size: 46)
                MotiveDeskStyle.bodyCopy(sale.name + " has left your inventory. The proceeds are in your operating balance.")
                MotiveDeskStyle.rule()
                MotiveDeskStyle.tableRow("Sale proceeds", MotiveDeskStyle.amount(sale.price))
                MotiveDeskStyle.tableRow("Acquisition and repairs", MotiveDeskStyle.amount(sale.cost))
                MotiveDeskStyle.rule()
                MotiveDeskStyle.metric("Realized result", MotiveDeskStyle.signedAmount(sale.profit))
                MotiveDeskStyle.action("Done", symbol: "checkmark") { dismiss() }
            }
            .padding(24)
        }
    }

    private func unavailableLot() -> some View {
        VStack(alignment: .leading, spacing: 15) {
            MotiveDeskStyle.title("Lot closed")
            MotiveDeskStyle.bodyCopy("This vehicle is no longer available on the current market.")
            MotiveDeskStyle.action("Back", symbol: "arrow.left") { dismiss() }
            Spacer()
        }
        .padding(20)
    }
}
