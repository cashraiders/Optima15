import SwiftUI

enum MotiveAgreementOutcome {
    case purchased, repaired, listed, withdrawn
    case sold(MotiveSale)
}

struct MotiveVehicleAgreement: View {
    @EnvironmentObject private var store: MotiveDealership
    @Environment(\.dismiss) private var dismiss
    let vehicleID: String
    let action: MotiveVehicleAction
    let completed: (MotiveAgreementOutcome) -> Void
    @State private var enteredPrice = ""
    @State private var message = ""
    @State private var didInitialize = false
    @State private var confirmNegotiatedPurchase = false
    @FocusState private var editing: Bool

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                if let car = store.car(vehicleID) {
                    MotiveDeskStyle.dialogHeader(titleKicker(car), title: actionTitle(car)) { dismiss() }
                    carIdentity(car)
                    agreementBody(car)
                    if !message.isEmpty { MotiveDeskStyle.feedback(message) }
                    agreementActions(car)
                } else {
                    MotiveDeskStyle.dialogHeader("Deal desk", title: "Lot closed") { dismiss() }
                }
            }
            .padding(.horizontal, 22)
            .padding(.top, 16)
            .padding(.bottom, 32)
        }
        .background(MotiveInk.paper)
        .foregroundStyle(MotiveInk.dark)
        .onAppear { initializeAmount() }
    }

    private func titleKicker(_ car: MotiveCar) -> String {
        switch action {
        case .bargain, .buy: "Acquisitions  /  " + MotiveFormat.lot(car.id)
        case .fix: "Work authorization"
        case .publish, .withdraw, .sell: "Vehicle sales"
        }
    }

    private func actionTitle(_ car: MotiveCar) -> String {
        switch action {
        case .bargain: "Negotiate an offer"
        case .buy: "Purchase order"
        case .fix: "Authorize repair"
        case .publish: car.listPrice == nil ? "Set an asking price" : "Revise listing"
        case .withdraw: "Withdraw listing?"
        case .sell: "Close this sale?"
        }
    }

    private func carIdentity(_ car: MotiveCar) -> some View {
        HStack(spacing: 12) {
            MotivePhoto(asset: car.imageName)
                .frame(width: 82, height: 56)
                .clipped()
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                MotiveDeskStyle.label("\(String(car.year))  /  \(car.bodyStyle)", size: 9)
                MotiveDeskStyle.title(car.name, size: 23)
            }
            Spacer(minLength: 0)
        }
        .padding(.bottom, 12)
        .overlay(alignment: .bottom) { MotiveDeskStyle.rule() }
    }

    @ViewBuilder private func agreementBody(_ car: MotiveCar) -> some View {
        switch action {
        case .bargain:
            negotiationTerms(car)
        case .buy:
            purchaseTerms(car)
        case let .fix(fault):
            repairTerms(car, fault: fault)
        case .publish:
            listingTerms(car)
        case .withdraw:
            MotiveDeskStyle.bodyCopy("The vehicle will return to the workshop. Its current buyer offer will expire, and you can relist it after completing any work.")
            MotiveDeskStyle.tableRow("Current asking price", MotiveDeskStyle.amount(car.listPrice ?? 0))
        case .sell:
            saleTerms(car)
        }
    }

    private func negotiationTerms(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack(spacing: 14) {
                MotiveDeskStyle.metric("Seller asks", MotiveDeskStyle.amount(car.currentAsk))
                MotiveDeskStyle.metric("Retail estimate", MotiveDeskStyle.amount(car.marketValue))
            }
            MotiveDeskStyle.bodyCopy("Make an offer to \(car.seller). Inspection findings can give you room to negotiate.")
            amountInput(caption: "Your offer", range: store.offerRange(car))
        }
    }

    private func purchaseTerms(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            MotiveDeskStyle.tableRow("Seller", car.seller)
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Agreed purchase price", MotiveDeskStyle.amount(car.currentAsk))
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Operating balance", MotiveDeskStyle.amount(store.state.cash))
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Balance after purchase", MotiveDeskStyle.amount(store.state.cash - car.currentAsk))
            if car.inspected.count < MotiveSystem.allCases.count {
                MotiveDeskStyle.bodyCopy("\(MotiveSystem.allCases.count - car.inspected.count) systems still need inspection. You can continue the inspection in your workshop.", size: 13)
                    .padding(.top, 12)
            }
        }
    }

    private func repairTerms(_ car: MotiveCar, fault: MotiveFault) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            MotiveDeskStyle.label(fault.system.title, color: MotiveInk.orange)
            MotiveDeskStyle.title(fault.repairName, size: 25)
            MotiveDeskStyle.bodyCopy(fault.symptom)
            MotiveDeskStyle.tableRow("Work order", fault.title)
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Parts and labor", MotiveDeskStyle.amount(fault.cost))
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Balance after repair", MotiveDeskStyle.amount(store.state.cash - fault.cost))
        }
    }

    private func listingTerms(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 14) {
                MotiveDeskStyle.metric("Cost basis", MotiveDeskStyle.amount(car.costBasis))
                MotiveDeskStyle.metric("Retail estimate", MotiveDeskStyle.amount(car.marketValue))
            }
            amountInput(caption: "Asking price", range: store.listingRange(car))
            if let amount = Int(enteredPrice) {
                MotiveDeskStyle.tableRow("Potential gross profit", MotiveDeskStyle.signedAmount(amount - car.costBasis))
            }
            MotiveDeskStyle.bodyCopy("Buyers may offer below the asking price. A revised price invites a fresh buyer offer.", size: 13)
        }
    }

    private func saleTerms(_ car: MotiveCar) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            MotiveDeskStyle.tableRow("Buyer", car.buyerName ?? "Private buyer")
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Offer", MotiveDeskStyle.amount(car.buyerOffer ?? 0))
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Purchase and repairs", MotiveDeskStyle.amount(car.costBasis))
            MotiveDeskStyle.rule()
            MotiveDeskStyle.tableRow("Realized profit", MotiveDeskStyle.signedAmount((car.buyerOffer ?? 0) - car.costBasis))
        }
    }

    private func amountInput(caption: String, range: ClosedRange<Int>) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            MotiveDeskStyle.label(caption, color: MotiveInk.dark)
            HStack(spacing: 8) {
                adjustButton("minus", name: "Lower price", range: range, increment: -100)
                HStack(spacing: 3) {
                    Text("$")
                    TextField("Amount", text: $enteredPrice)
                        .keyboardType(.numberPad)
                        .focused($editing)
                        .accessibilityLabel(caption + " in dollars")
                        .onChange(of: enteredPrice) { _, value in
                            let digits = String(value.filter { $0.isASCII && $0.isNumber }.prefix(8))
                            if digits != value { enteredPrice = digits }
                        }
                }
                .font(MotiveType.display(32))
                .fixedSize(horizontal: true, vertical: false)
                .frame(maxWidth: .infinity)
                adjustButton("plus", name: "Raise price", range: range, increment: 100)
            }
            .padding(6)
            .overlay { Rectangle().strokeBorder(MotiveInk.line, lineWidth: 1).allowsHitTesting(false) }
            HStack {
                MotiveDeskStyle.label(MotiveDeskStyle.amount(range.lowerBound), size: 9)
                Spacer()
                MotiveDeskStyle.label(MotiveDeskStyle.amount(range.upperBound), size: 9)
            }
            if range.lowerBound < range.upperBound {
                Slider(value: sliderValue(range), in: Double(range.lowerBound)...Double(range.upperBound), step: 1)
                    .tint(MotiveInk.orange)
                    .accessibilityLabel(caption)
                    .accessibilityValue(enteredPrice + " dollars")
            }
        }
        .padding(.vertical, 7)
    }

    private func adjustButton(_ symbol: String, name: String, range: ClosedRange<Int>, increment: Int) -> some View {
        MotiveDeskStyle.iconButton(symbol, label: name + " by 100 dollars") {
            editing = false
            let current = Int(enteredPrice) ?? range.lowerBound
            enteredPrice = String(min(range.upperBound, max(range.lowerBound, current + increment)))
        }
    }

    private func sliderValue(_ bounds: ClosedRange<Int>) -> Binding<Double> {
        Binding {
            Double(min(bounds.upperBound, max(bounds.lowerBound, Int(enteredPrice) ?? bounds.lowerBound)))
        } set: { value in
            editing = false
            enteredPrice = String(Int(value.rounded()))
        }
    }

    @ViewBuilder private func agreementActions(_ car: MotiveCar) -> some View {
        switch action {
        case .bargain:
            MotiveDeskStyle.action("Send offer", symbol: "paperplane") { sendProposal(car) }
            MotiveDeskStyle.action("Buy at " + MotiveDeskStyle.amount(car.currentAsk), symbol: "arrow.right", style: .secondary) {
                confirmNegotiatedPurchase = true
            }
            .alert("Confirm purchase", isPresented: $confirmNegotiatedPurchase) {
                Button("Cancel", role: .cancel) {}
                Button("Buy vehicle") { buyCar(car) }
            } message: {
                Text("Purchase \(car.name) for \(MotiveDeskStyle.amount(car.currentAsk))?")
            }
        case .buy:
            MotiveDeskStyle.action("Confirm purchase", symbol: "checkmark") { buyCar(car) }
        case let .fix(fault):
            MotiveDeskStyle.action("Approve " + MotiveDeskStyle.amount(fault.cost), symbol: "wrench") { approveRepair(car, fault: fault) }
        case .publish:
            MotiveDeskStyle.action(car.listPrice == nil ? "Publish listing" : "Update asking price", symbol: "arrow.up.right") { publishCar(car) }
        case .withdraw:
            MotiveDeskStyle.action("Withdraw from sale", symbol: "arrow.uturn.backward") { withdrawCar(car) }
        case .sell:
            MotiveDeskStyle.action("Accept buyer offer", symbol: "checkmark") { acceptBuyer(car) }
        }
    }

    private func initializeAmount() {
        guard !didInitialize, let car = store.car(vehicleID) else { return }
        didInitialize = true
        switch action {
        case .publish:
            let range = store.listingRange(car)
            enteredPrice = String(min(range.upperBound, max(range.lowerBound, car.listPrice ?? car.marketValue)))
        case .bargain:
            let range = store.offerRange(car)
            enteredPrice = String(min(range.upperBound, max(range.lowerBound, (car.currentAsk * 90 / 100) / 50 * 50)))
        default: break
        }
    }

    private func validatedAmount(_ range: ClosedRange<Int>) -> Int? {
        editing = false
        guard let value = Int(enteredPrice), range.contains(value) else {
            message = "Enter an amount between \(MotiveDeskStyle.amount(range.lowerBound)) and \(MotiveDeskStyle.amount(range.upperBound))."
            return nil
        }
        return value
    }

    private func sendProposal(_ car: MotiveCar) {
        guard let offer = validatedAmount(store.offerRange(car)) else { return }
        message = store.negotiate(car.id, offer: offer)
        if let latest = store.car(car.id), let entered = Int(enteredPrice), entered > latest.currentAsk {
            enteredPrice = String(latest.currentAsk)
        }
    }

    private func buyCar(_ car: MotiveCar) {
        message = store.purchase(car.id)
        if store.state.garage.contains(where: { $0.id == car.id }) { completed(.purchased) }
    }

    private func approveRepair(_ car: MotiveCar, fault: MotiveFault) {
        message = store.repair(car.id, faultID: fault.id)
        if store.car(car.id)?.repairedIDs.contains(fault.id) == true { completed(.repaired) }
    }

    private func publishCar(_ car: MotiveCar) {
        guard let value = validatedAmount(store.listingRange(car)) else { return }
        message = store.list(car.id, price: value)
        if store.car(car.id)?.listPrice == value { completed(.listed) }
    }

    private func withdrawCar(_ car: MotiveCar) {
        message = store.unlist(car.id)
        if store.car(car.id)?.listPrice == nil { completed(.withdrawn) }
    }

    private func acceptBuyer(_ car: MotiveCar) {
        let previousCount = store.state.sales.count
        message = store.sell(car.id)
        if store.state.sales.count > previousCount, let sale = store.state.sales.first {
            completed(.sold(sale))
        }
    }
}
