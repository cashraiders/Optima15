enum MotiveAreaRegister {
    static let all: [MotiveDistrict] = [
        silverLake(), northPark(), westEnd(), cedarGrove(),
        oldTown(), mapleTerrace(), brookside(), harborPoint(),
        parkMesa(), laurelHeights(), southGate(), riverWard(),
        eastRidge(), glenPark(), oakValley(), millDistrict(),
        bayview(), crownHill(), collegePark(), copperHill(),
        longBeach(), gardenRow(), millerCreek(), northfield(),
        westhaven(), beaconHill(), grandJunction(), marinaBay(),
        fairview(), ashwood(), pineRidge(), unionSquare(),
        stonebridge(), quarryHill(), highlandPark(), bellevue(),
        southport(), willowBend(), rosemont(), greenfield(),
        summitGrove(), newHarbor(), elmTerrace(), railwayQuarter(),
        commerceHill(), northLanding(), cottonwood(), palmerSquare(),
    ]

    static func silverLake() -> MotiveDistrict {
        MotiveDistrict(name: "Silver Lake", laborRate: 104, mileageFactor: 97)
    }

    static func northPark() -> MotiveDistrict {
        MotiveDistrict(name: "North Park", laborRate: 96, mileageFactor: 99)
    }

    static func westEnd() -> MotiveDistrict {
        MotiveDistrict(name: "West End", laborRate: 111, mileageFactor: 95)
    }

    static func cedarGrove() -> MotiveDistrict {
        MotiveDistrict(name: "Cedar Grove", laborRate: 91, mileageFactor: 104)
    }

    static func oldTown() -> MotiveDistrict {
        MotiveDistrict(name: "Old Town", laborRate: 106, mileageFactor: 94)
    }

    static func mapleTerrace() -> MotiveDistrict {
        MotiveDistrict(name: "Maple Terrace", laborRate: 102, mileageFactor: 101)
    }

    static func brookside() -> MotiveDistrict {
        MotiveDistrict(name: "Brookside", laborRate: 87, mileageFactor: 105)
    }

    static func harborPoint() -> MotiveDistrict {
        MotiveDistrict(name: "Harbor Point", laborRate: 113, mileageFactor: 98)
    }

    static func parkMesa() -> MotiveDistrict {
        MotiveDistrict(name: "Park Mesa", laborRate: 93, mileageFactor: 102)
    }

    static func laurelHeights() -> MotiveDistrict {
        MotiveDistrict(name: "Laurel Heights", laborRate: 115, mileageFactor: 93)
    }

    static func southGate() -> MotiveDistrict {
        MotiveDistrict(name: "South Gate", laborRate: 89, mileageFactor: 108)
    }

    static func riverWard() -> MotiveDistrict {
        MotiveDistrict(name: "River Ward", laborRate: 94, mileageFactor: 102)
    }

    static func eastRidge() -> MotiveDistrict {
        MotiveDistrict(name: "East Ridge", laborRate: 99, mileageFactor: 105)
    }

    static func glenPark() -> MotiveDistrict {
        MotiveDistrict(name: "Glen Park", laborRate: 104, mileageFactor: 100)
    }

    static func oakValley() -> MotiveDistrict {
        MotiveDistrict(name: "Oak Valley", laborRate: 92, mileageFactor: 106)
    }

    static func millDistrict() -> MotiveDistrict {
        MotiveDistrict(name: "Mill District", laborRate: 95, mileageFactor: 104)
    }

    static func bayview() -> MotiveDistrict {
        MotiveDistrict(name: "Bayview", laborRate: 110, mileageFactor: 97)
    }

    static func crownHill() -> MotiveDistrict {
        MotiveDistrict(name: "Crown Hill", laborRate: 107, mileageFactor: 96)
    }

    static func collegePark() -> MotiveDistrict {
        MotiveDistrict(name: "College Park", laborRate: 90, mileageFactor: 107)
    }

    static func copperHill() -> MotiveDistrict {
        MotiveDistrict(name: "Copper Hill", laborRate: 98, mileageFactor: 102)
    }

    static func longBeach() -> MotiveDistrict {
        MotiveDistrict(name: "Long Beach", laborRate: 103, mileageFactor: 101)
    }

    static func gardenRow() -> MotiveDistrict {
        MotiveDistrict(name: "Garden Row", laborRate: 108, mileageFactor: 97)
    }

    static func millerCreek() -> MotiveDistrict {
        MotiveDistrict(name: "Miller Creek", laborRate: 85, mileageFactor: 113)
    }

    static func northfield() -> MotiveDistrict {
        MotiveDistrict(name: "Northfield", laborRate: 88, mileageFactor: 109)
    }

    static func westhaven() -> MotiveDistrict {
        MotiveDistrict(name: "Westhaven", laborRate: 101, mileageFactor: 99)
    }

    static func beaconHill() -> MotiveDistrict {
        MotiveDistrict(name: "Beacon Hill", laborRate: 114, mileageFactor: 94)
    }

    static func grandJunction() -> MotiveDistrict {
        MotiveDistrict(name: "Grand Junction", laborRate: 92, mileageFactor: 111)
    }

    static func marinaBay() -> MotiveDistrict {
        MotiveDistrict(name: "Marina Bay", laborRate: 117, mileageFactor: 96)
    }

    static func fairview() -> MotiveDistrict {
        MotiveDistrict(name: "Fairview", laborRate: 99, mileageFactor: 103)
    }

    static func ashwood() -> MotiveDistrict {
        MotiveDistrict(name: "Ashwood", laborRate: 93, mileageFactor: 108)
    }

    static func pineRidge() -> MotiveDistrict {
        MotiveDistrict(name: "Pine Ridge", laborRate: 88, mileageFactor: 112)
    }

    static func unionSquare() -> MotiveDistrict {
        MotiveDistrict(name: "Union Square", laborRate: 109, mileageFactor: 95)
    }

    static func stonebridge() -> MotiveDistrict {
        MotiveDistrict(name: "Stonebridge", laborRate: 100, mileageFactor: 106)
    }

    static func quarryHill() -> MotiveDistrict {
        MotiveDistrict(name: "Quarry Hill", laborRate: 84, mileageFactor: 114)
    }

    static func highlandPark() -> MotiveDistrict {
        MotiveDistrict(name: "Highland Park", laborRate: 112, mileageFactor: 96)
    }

    static func bellevue() -> MotiveDistrict {
        MotiveDistrict(name: "Bellevue", laborRate: 110, mileageFactor: 98)
    }

    static func southport() -> MotiveDistrict {
        MotiveDistrict(name: "Southport", laborRate: 96, mileageFactor: 105)
    }

    static func willowBend() -> MotiveDistrict {
        MotiveDistrict(name: "Willow Bend", laborRate: 91, mileageFactor: 110)
    }

    static func rosemont() -> MotiveDistrict {
        MotiveDistrict(name: "Rosemont", laborRate: 104, mileageFactor: 97)
    }

    static func greenfield() -> MotiveDistrict {
        MotiveDistrict(name: "Greenfield", laborRate: 90, mileageFactor: 111)
    }

    static func summitGrove() -> MotiveDistrict {
        MotiveDistrict(name: "Summit Grove", laborRate: 109, mileageFactor: 99)
    }

    static func newHarbor() -> MotiveDistrict {
        MotiveDistrict(name: "New Harbor", laborRate: 101, mileageFactor: 103)
    }

    static func elmTerrace() -> MotiveDistrict {
        MotiveDistrict(name: "Elm Terrace", laborRate: 98, mileageFactor: 102)
    }

    static func railwayQuarter() -> MotiveDistrict {
        MotiveDistrict(name: "Railway Quarter", laborRate: 92, mileageFactor: 106)
    }

    static func commerceHill() -> MotiveDistrict {
        MotiveDistrict(name: "Commerce Hill", laborRate: 105, mileageFactor: 99)
    }

    static func northLanding() -> MotiveDistrict {
        MotiveDistrict(name: "North Landing", laborRate: 95, mileageFactor: 109)
    }

    static func cottonwood() -> MotiveDistrict {
        MotiveDistrict(name: "Cottonwood", laborRate: 86, mileageFactor: 114)
    }

    static func palmerSquare() -> MotiveDistrict {
        MotiveDistrict(name: "Palmer Square", laborRate: 106, mileageFactor: 98)
    }
}
