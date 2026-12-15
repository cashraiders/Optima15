import Foundation

enum MotiveExchange {
    static func openingLedger() -> MotiveLedger {
        var ledger = MotiveLedger()
        ledger.entries.append(MotiveEntry(id: "opening", day: 1, title: "Opening capital", amount: ledger.cash))
        applyBulletin(to: &ledger)
        addListings(to: &ledger)
        return ledger
    }

    static func addListings(to ledger: inout MotiveLedger) {
        for _ in 0..<6 {
            let listing = makeListing(serial: ledger.nextSerial, day: ledger.day)
            ledger.market.append(listing)
            ledger.nextSerial += 1
        }
    }

    static func applyBulletin(to ledger: inout MotiveLedger) {
        let calendar = MotiveTradeCalendar.all
        let bulletin = calendar[(ledger.day - 1) % calendar.count]
        ledger.marketHeadline = bulletin.headline
        ledger.budgetDemand = bulletin.budget
        ledger.sportDemand = bulletin.sport
        ledger.collectorDemand = bulletin.collector
        ledger.marketIndex = 100 + (bulletin.budget + bulletin.sport + bulletin.collector) / 3
    }

    static func makeListing(serial: Int, day: Int) -> MotiveCar {
        let editions = MotiveModelRegister.all
        let edition = editions[serial % editions.count]
        var sequence = MotiveSequence((serial + 1) * 317 + day * 457)
        let district = serial < 3 ? MotiveAreaRegister.all[serial] : sequence.choose(MotiveAreaRegister.all)
        let vendor = serial < 3 ? MotiveSellerBook.all[serial] : sequence.choose(MotiveSellerBook.all)
        let mileage = max(1000, edition.mileage * district.mileageFactor / 100 + sequence.next(in: -2800...2800))
        let cleanValue = roundedToFifty(edition.value * sequence.next(in: 96...104) / 100)
        let faults = buildFaults(edition, area: district, serial: serial, sequence: &sequence)
        let estimatedValue = cleanValue - faults.reduce(0) { $0 + $1.cost * 125 / 100 }
        let ask = roundedToFifty(max(cleanValue / 2, estimatedValue) * sequence.next(in: 85...98) / 100)
        return MotiveCar(id: "lot-\(serial + 1)", name: edition.name, year: edition.year, mileage: mileage,
                         specialty: edition.specialty, imageName: edition.image, location: district.name,
                         seller: vendor.name, gearbox: edition.gearbox, fuel: edition.fuel, bodyStyle: edition.bodyStyle,
                         story: vendor.story, askingPrice: ask, cleanValue: cleanValue,
                         sellerMargin: vendor.margin, faults: faults, serial: serial)
    }

    static func buildFaults(_ edition: MotiveEdition, area: MotiveDistrict, serial: Int, sequence: inout MotiveSequence) -> [MotiveFault] {
        var systems = MotiveSystem.allCases
        let count = serial == 0 ? 3 : sequence.next(in: 1...4)
        var faults: [MotiveFault] = []
        for index in 0..<count {
            let pick = serial == 0 && index == 0 ? 0 : sequence.next(in: 0...(systems.count - 1))
            let system = systems.remove(at: pick)
            let choices = MotiveDiagnosticAtlas.all.filter { $0.system == system }
            let finding = sequence.choose(choices)
            let partsPercent = edition.specialty == .collector ? 140 : (edition.specialty == .sport ? 120 : 100)
            let estimate = finding.repair.parts * partsPercent / 100 + finding.repair.minutes * area.laborRate / 60
            faults.append(MotiveFault(id: finding.key, title: finding.title, symptom: finding.symptom,
                                      system: finding.system, repairName: finding.repair.name,
                                      cost: roundedToFive(estimate), penalty: finding.penalty))
        }
        return faults
    }

    static func roundedToFifty(_ amount: Int) -> Int {
        (amount + 25) / 50 * 50
    }

    static func roundedToFive(_ amount: Int) -> Int {
        (amount + 2) / 5 * 5
    }

    static func sellerFloor(_ car: MotiveCar, specialty: MotiveSpecialty) -> Int {
        let expertise = car.specialty == specialty ? 2 : 0
        let deduction = car.visibleFaults.reduce(0) { $0 + $1.cost } * 65 / 100
        return roundedToFive(max(car.askingPrice * 62 / 100,
                                 car.askingPrice * (100 - car.sellerMargin - expertise) / 100 - deduction))
    }

    static func nextCounter(_ car: MotiveCar, offer: Int, floor: Int) -> Int {
        let distance = car.currentAsk - max(floor, offer)
        let concession = max(25, distance * (35 + car.offerRounds * 6) / 100)
        return min(car.currentAsk, max(floor, roundedToFive(car.currentAsk - concession)))
    }

    static func matchBuyer(for car: inout MotiveCar, ledger: MotiveLedger) {
        guard let ask = car.listPrice else { return }
        var sequence = MotiveSequence(car.serial * 1093 + ledger.day * 127 + 19)
        let buyer = sequence.choose(MotiveBuyerBook.all)
        let affinity = buyer.interest == car.specialty ? 4 : 0
        let expertise = car.specialty == ledger.specialty ? 3 : 0
        let reputation = min(3, ledger.reputation / 10)
        let percent = buyer.offerPercent + affinity + expertise + reputation + ledger.demand(for: car.specialty)
        let bid = roundedToFive(car.marketValue * percent / 100)
        car.buyerName = buyer.name
        car.buyerOffer = min(ask, bid)
    }
}
