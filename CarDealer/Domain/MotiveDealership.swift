import Combine
import Foundation

@MainActor
final class MotiveDealership: ObservableObject {
    @Published private(set) var state: MotiveLedger
    private let defaults: UserDefaults
    private let storageKey = "lotline.dealership.ledger.v1"
    private let saveURL: URL
    private var livePulse: (budget: Int, sport: Int, collector: Int)?

    init(defaults: UserDefaults = .standard, saveURL: URL? = nil) {
        self.defaults = defaults
        let destination = saveURL ?? URL.applicationSupportDirectory
            .appendingPathComponent("Lotline", isDirectory: true)
            .appendingPathComponent("Dealership.json")
        self.saveURL = destination
        let decoder = JSONDecoder()
        let recovery = defaults.data(forKey: storageKey).flatMap { try? decoder.decode(MotiveLedger.self, from: $0) }
        let saved = (try? Data(contentsOf: destination)).flatMap { try? decoder.decode(MotiveLedger.self, from: $0) }
        state = recovery ?? saved ?? MotiveExchange.openingLedger()
    }

    var totalProfit: Int { state.sales.reduce(0) { $0 + $1.profit } }
    var stockValue: Int { state.garage.reduce(0) { $0 + $1.marketValue } }

    func car(_ id: String) -> MotiveCar? {
        state.market.first { $0.id == id } ?? state.garage.first { $0.id == id }
    }

    func offerRange(_ car: MotiveCar) -> ClosedRange<Int> {
        (car.askingPrice * 60 / 100)...car.currentAsk
    }

    func listingRange(_ car: MotiveCar) -> ClosedRange<Int> {
        let value = car.marketValue
        return (value * 60 / 100)...(value * 150 / 100)
    }

    func toggleFavorite(_ id: String) {
        guard state.market.contains(where: { $0.id == id }) else { return }
        var next = state
        if next.favorites.contains(id) {
            next.favorites.remove(id)
        } else {
            next.favorites.insert(id)
        }
        commit(next)
    }

    @discardableResult
    func inspect(_ id: String, system: MotiveSystem) -> String {
        var next = state
        if let index = next.market.firstIndex(where: { $0.id == id }) {
            let message = inspectCar(&next.market[index], system: system)
            commit(next)
            return message
        }
        if let index = next.garage.firstIndex(where: { $0.id == id }) {
            let message = inspectCar(&next.garage[index], system: system)
            commit(next)
            return message
        }
        return unavailable()
    }

    @discardableResult
    func negotiate(_ id: String, offer: Int) -> String {
        var next = state
        guard let index = next.market.firstIndex(where: { $0.id == id }) else { return unavailable() }
        var car = next.market[index]
        guard car.offerRounds < 3 else { return "The seller is firm at \(money(car.currentAsk)) today." }
        guard offerRange(car).contains(offer) else {
            return "Choose an offer between \(money(offerRange(car).lowerBound)) and \(money(car.currentAsk))."
        }
        car.offerRounds += 1
        let floor = MotiveExchange.sellerFloor(car, specialty: next.specialty)
        let accepted = offer >= min(floor, car.currentAsk)
        car.negotiatedPrice = accepted ? offer : MotiveExchange.nextCounter(car, offer: offer, floor: floor)
        next.market[index] = car
        commit(next)
        return accepted
            ? "Offer accepted. Buy the car for \(money(car.currentAsk))."
            : "\(car.seller) counters at \(money(car.currentAsk))."
    }

    @discardableResult
    func purchase(_ id: String) -> String {
        var next = state
        guard let index = next.market.firstIndex(where: { $0.id == id }) else { return unavailable() }
        var car = next.market[index]
        guard next.cash >= car.currentAsk else { return shortfall(car.currentAsk - next.cash) }
        car.paidPrice = car.currentAsk
        car.acquiredDay = next.day
        next.market.remove(at: index)
        next.favorites.remove(id)
        next.garage.insert(car, at: 0)
        record(-car.paidPrice, title: "Bought \(car.name)", in: &next)
        commit(next)
        return "\(car.name) is in your garage."
    }

    @discardableResult
    func repair(_ id: String, faultID: String) -> String {
        var next = state
        guard let index = next.garage.firstIndex(where: { $0.id == id }) else { return "Buy this vehicle before booking repairs." }
        var car = next.garage[index]
        guard car.listPrice == nil else { return "Withdraw the listing before booking a repair." }
        guard let fault = car.visibleFaults.first(where: { $0.id == faultID }) else { return "No open repair order for this fault." }
        guard next.cash >= fault.cost else { return shortfall(fault.cost - next.cash) }
        car.repairedIDs.insert(faultID)
        car.repairSpend += fault.cost
        next.garage[index] = car
        record(-fault.cost, title: "\(car.name) · \(fault.repairName)", in: &next)
        commit(next)
        return "Repair complete. Condition is now \(car.condition)%."
    }

    @discardableResult
    func list(_ id: String, price: Int) -> String {
        var next = state
        guard let index = next.garage.firstIndex(where: { $0.id == id }) else { return unavailable() }
        var car = next.garage[index]
        let range = listingRange(car)
        guard range.contains(price) else {
            return "Set a price between \(money(range.lowerBound)) and \(money(range.upperBound))."
        }
        car.listPrice = price
        MotiveExchange.matchBuyer(for: &car, ledger: next)
        next.garage[index] = car
        commit(next)
        return "\(car.name) is listed. Your first buyer offer is ready."
    }

    @discardableResult
    func unlist(_ id: String) -> String {
        var next = state
        guard let index = next.garage.firstIndex(where: { $0.id == id }),
              next.garage[index].listPrice != nil else { return "This vehicle is not on sale." }
        next.garage[index].listPrice = nil
        next.garage[index].buyerName = nil
        next.garage[index].buyerOffer = nil
        commit(next)
        return "Listing withdrawn. The car is available for workshop jobs."
    }

    @discardableResult
    func sell(_ id: String) -> String {
        var next = state
        guard let index = next.garage.firstIndex(where: { $0.id == id }) else { return unavailable() }
        let car = next.garage[index]
        guard car.listPrice != nil, let price = car.buyerOffer, let buyer = car.buyerName else {
            return "List the car to receive a buyer offer."
        }
        let sale = MotiveSale(id: car.id, name: car.name, day: next.day, price: price,
                              cost: car.costBasis, imageName: car.imageName, buyer: buyer)
        next.sales.insert(sale, at: 0)
        next.garage.remove(at: index)
        next.reputation += car.specialty == next.specialty ? 2 : 1
        record(price, title: "Sold \(car.name)", in: &next)
        commit(next)
        return "\(buyer) bought \(car.name) for \(money(price))."
    }

    @discardableResult
    func advanceDay() -> String {
        var next = state
        next.day += 1
        next.market = next.market.filter { next.favorites.contains($0.id) }
        for index in next.market.indices { next.market[index].offerRounds = 0 }
        applyCurrentFeed(to: &next)
        MotiveExchange.addListings(to: &next)
        if next.garage.isEmpty, let cheapest = next.market.map(\.currentAsk).min(), next.cash < cheapest {
            record(1_200, title: "Sourcing commission", in: &next)
        }
        refreshBuyers(in: &next)
        commit(next)
        let retained = next.favorites.count
        let saved = retained == 0 ? "" : " Your watchlist kept \(retained) \(retained == 1 ? "lot" : "lots")."
        return "Day \(next.day) is open. Six new listings have arrived." + saved
    }

    @discardableResult
    func changeSpecialty(_ value: MotiveSpecialty) -> String {
        var next = state
        next.specialty = value
        commit(next)
        return "Your dealership now specializes in \(value.title.lowercased()) cars."
    }

    func applyMarketPulse(budget: Int, sport: Int, collector: Int) {
        livePulse = (min(12, max(-12, budget)), min(12, max(-12, sport)), min(12, max(-12, collector)))
        var next = state
        applyCurrentFeed(to: &next)
        commit(next)
    }

    private func applyCurrentFeed(to next: inout MotiveLedger) {
        MotiveExchange.applyBulletin(to: &next)
        guard let pulse = livePulse else { return }
        next.budgetDemand = combinedDemand(local: next.budgetDemand, pulse: pulse.budget)
        next.sportDemand = combinedDemand(local: next.sportDemand, pulse: pulse.sport)
        next.collectorDemand = combinedDemand(local: next.collectorDemand, pulse: pulse.collector)
        next.marketIndex = 100 + (next.budgetDemand + next.sportDemand + next.collectorDemand) / 3
    }

    private func combinedDemand(local: Int, pulse: Int) -> Int {
        min(18, max(-18, local + pulse))
    }

    private func refreshBuyers(in next: inout MotiveLedger) {
        for index in next.garage.indices where next.garage[index].listPrice != nil {
            var car = next.garage[index]
            MotiveExchange.matchBuyer(for: &car, ledger: next)
            next.garage[index] = car
        }
    }

    private func inspectCar(_ car: inout MotiveCar, system: MotiveSystem) -> String {
        car.inspected.insert(system)
        if let fault = car.visibleFaults.first(where: { $0.system == system }) {
            return "\(fault.title). \(fault.symptom)"
        }
        return "\(system.title) passed inspection. No work needed."
    }

    private func record(_ amount: Int, title: String, in next: inout MotiveLedger) {
        next.cash += amount
        next.entries.insert(MotiveEntry(id: UUID().uuidString, day: next.day, title: title, amount: amount), at: 0)
    }

    private func commit(_ next: MotiveLedger) {
        guard next != state, let data = try? JSONEncoder().encode(next) else { return }
        do {
            try FileManager.default.createDirectory(at: saveURL.deletingLastPathComponent(), withIntermediateDirectories: true)
            try data.write(to: saveURL, options: .atomic)
            defaults.removeObject(forKey: storageKey)
        } catch {
            defaults.set(data, forKey: storageKey)
        }
        state = next
    }

    private func money(_ amount: Int) -> String {
        amount.formatted(.currency(code: "USD").precision(.fractionLength(0)).locale(Locale(identifier: "en_US")))
    }

    private func shortfall(_ amount: Int) -> String {
        "You need another \(money(amount)) in available funds."
    }

    private func unavailable() -> String {
        "This vehicle is no longer available."
    }
}
