import Foundation

enum MotiveSpecialty: String, Codable, CaseIterable, Identifiable {
    case budget, sport, collector

    var id: Self { self }

    var title: String {
        switch self {
        case .budget: "Budget"
        case .sport: "Sports"
        case .collector: "Collector"
        }
    }

    var symbol: String {
        switch self {
        case .budget: "car.side"
        case .sport: "gauge.with.dots.needle.67percent"
        case .collector: "sparkles"
        }
    }
}

enum MotiveSystem: String, Codable, CaseIterable, Identifiable {
    case engine, transmission, chassis, body, cabin, electrics

    var id: Self { self }

    var title: String {
        switch self {
        case .engine: "Engine"
        case .transmission: "Transmission"
        case .chassis: "Chassis"
        case .body: "Bodywork"
        case .cabin: "Interior"
        case .electrics: "Electrical"
        }
    }

    var symbol: String {
        switch self {
        case .engine: "engine.combustion"
        case .transmission: "gearshape.2"
        case .chassis: "tirepressure"
        case .body: "car.side"
        case .cabin: "steeringwheel"
        case .electrics: "bolt"
        }
    }
}

struct MotiveWorkOrder {
    let name: String
    let parts: Int
    let minutes: Int
}

struct MotiveFinding {
    let key: String
    let title: String
    let symptom: String
    let system: MotiveSystem
    let repair: MotiveWorkOrder
    let penalty: Int
}

struct MotiveFault: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let symptom: String
    let system: MotiveSystem
    let repairName: String
    let cost: Int
    let penalty: Int
}

struct MotiveEdition {
    let name: String
    let year: Int
    let specialty: MotiveSpecialty
    let value: Int
    let mileage: Int
    let gearbox: String
    let fuel: String
    let bodyStyle: String
    let image: String
}

struct MotiveVendor {
    let name: String
    let story: String
    let margin: Int
}

struct MotiveCustomer {
    let name: String
    let interest: MotiveSpecialty
    let offerPercent: Int
}

struct MotiveDistrict {
    let name: String
    let laborRate: Int
    let mileageFactor: Int
}

struct MotiveBulletin {
    let headline: String
    let budget: Int
    let sport: Int
    let collector: Int
}

struct MotiveCar: Identifiable, Codable, Equatable {
    let id: String
    let name: String
    let year: Int
    let mileage: Int
    let specialty: MotiveSpecialty
    let imageName: String
    let location: String
    let seller: String
    let gearbox: String
    let fuel: String
    let bodyStyle: String
    let story: String
    let askingPrice: Int
    let cleanValue: Int
    let sellerMargin: Int
    let faults: [MotiveFault]
    let serial: Int
    var inspected: Set<MotiveSystem> = []
    var repairedIDs: Set<String> = []
    var negotiatedPrice: Int?
    var offerRounds = 0
    var paidPrice = 0
    var repairSpend = 0
    var acquiredDay: Int?
    var listPrice: Int?
    var buyerOffer: Int?
    var buyerName: String?

    var currentAsk: Int { negotiatedPrice ?? askingPrice }
    var remainingFaults: [MotiveFault] { faults.filter { !repairedIDs.contains($0.id) } }
    var visibleFaults: [MotiveFault] { remainingFaults.filter { inspected.contains($0.system) } }
    var condition: Int { max(35, 100 - remainingFaults.reduce(0) { $0 + $1.penalty }) }
    var marketValue: Int {
        let discount = remainingFaults.reduce(0) { $0 + $1.cost * 125 / 100 }
        return max(cleanValue * 55 / 100, cleanValue - discount)
    }
    var costBasis: Int { paidPrice + repairSpend }
}

struct MotiveSale: Identifiable, Codable, Equatable {
    let id: String
    let name: String
    let day: Int
    let price: Int
    let cost: Int
    let imageName: String
    let buyer: String
    var profit: Int { price - cost }
}

struct MotiveEntry: Identifiable, Codable, Equatable {
    let id: String
    let day: Int
    let title: String
    let amount: Int
}

struct MotiveLedger: Codable, Equatable {
    var day = 1
    var cash = 48_500
    var reputation = 1
    var specialty = MotiveSpecialty.budget
    var market: [MotiveCar] = []
    var garage: [MotiveCar] = []
    var sales: [MotiveSale] = []
    var entries: [MotiveEntry] = []
    var favorites: Set<String> = []
    var marketHeadline = "Fresh stock arrives at the exchange."
    var marketIndex = 100
    var budgetDemand = 0
    var sportDemand = 0
    var collectorDemand = 0
    var nextSerial = 0

    func demand(for specialty: MotiveSpecialty) -> Int {
        switch specialty {
        case .budget: budgetDemand
        case .sport: sportDemand
        case .collector: collectorDemand
        }
    }
}

struct MotiveSequence {
    private var seed: UInt64

    init(_ seed: Int) {
        self.seed = UInt64(truncatingIfNeeded: seed)
    }

    mutating func next(in range: ClosedRange<Int>) -> Int {
        seed = seed &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
        return range.lowerBound + Int((seed >> 32) % UInt64(range.count))
    }

    mutating func choose<T>(_ items: [T]) -> T {
        items[next(in: 0...(items.count - 1))]
    }
}
