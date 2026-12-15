enum MotiveTradeCalendar {
    static let all: [MotiveBulletin] = [
        openingExchange(), commuterRush(), classicWeekend(), trackCalendar(),
        estateOrders(), rainForecast(), museumSale(), touringRally(),
        localFleets(), slowAuctions(), clubMeeting(), dealerClearance(),
        sunnyRoutes(), workshopQueues(), schoolRuns(), classicFeature(),
        winterStorage(), sprintSeries(), fuelBudgets(), garageLeases(),
        eveningCruise(), campusMove(), longWeekend(), partsSupply(),
        tradeArrivals(), roadReopening(), ownerGathering(), insuranceShift(),
        urbanParking(), enduranceNews(), restorationShow(), rentalReturns(),
        workshopAdvice(), coastalTrip(), estateShortage(), privateSale(),
        clubHolidays(), quietForecourt(), railWorks(), vintageRally(),
        sportArrivals(), familyTravel(), eveningAuction(), serviceSeason(),
        newLicenses(), independentShow(),
    ]

    static func openingExchange() -> MotiveBulletin {
        MotiveBulletin(headline: "Fresh listings bring buyers back to the exchange.", budget: 0, sport: 0, collector: 0)
    }

    static func commuterRush() -> MotiveBulletin {
        MotiveBulletin(headline: "Commuter demand lifts prices on practical daily drivers.", budget: 5, sport: 0, collector: -1)
    }

    static func classicWeekend() -> MotiveBulletin {
        MotiveBulletin(headline: "A weekend concours brings collectors into town.", budget: 0, sport: 1, collector: 7)
    }

    static func trackCalendar() -> MotiveBulletin {
        MotiveBulletin(headline: "The new track calendar puts sports coupes on shopping lists.", budget: -1, sport: 6, collector: 1)
    }

    static func estateOrders() -> MotiveBulletin {
        MotiveBulletin(headline: "Family buyers are competing for affordable estates.", budget: 6, sport: -1, collector: 0)
    }

    static func rainForecast() -> MotiveBulletin {
        MotiveBulletin(headline: "Wet weather shifts attention toward everyday cars.", budget: 4, sport: -4, collector: -1)
    }

    static func museumSale() -> MotiveBulletin {
        MotiveBulletin(headline: "Recent museum sales have buyers looking for period cars.", budget: -1, sport: 1, collector: 6)
    }

    static func touringRally() -> MotiveBulletin {
        MotiveBulletin(headline: "Touring rally entries send enthusiasts looking for another car.", budget: 0, sport: 5, collector: 3)
    }

    static func localFleets() -> MotiveBulletin {
        MotiveBulletin(headline: "Independent fleets are bidding on practical stock.", budget: 7, sport: -2, collector: -1)
    }

    static func slowAuctions() -> MotiveBulletin {
        MotiveBulletin(headline: "A quiet auction week gives collectors room to negotiate.", budget: 0, sport: 1, collector: -5)
    }

    static func clubMeeting() -> MotiveBulletin {
        MotiveBulletin(headline: "A regional owners' meeting draws fresh collector interest.", budget: -1, sport: 2, collector: 5)
    }

    static func dealerClearance() -> MotiveBulletin {
        MotiveBulletin(headline: "Trade sellers have released a batch of inexpensive cars.", budget: -5, sport: 0, collector: 1)
    }

    static func sunnyRoutes() -> MotiveBulletin {
        MotiveBulletin(headline: "Fine touring weather lifts demand for sporting cars.", budget: 0, sport: 5, collector: 2)
    }

    static func workshopQueues() -> MotiveBulletin {
        MotiveBulletin(headline: "Long workshop queues leave buyers cautious about older stock.", budget: 2, sport: 0, collector: -4)
    }

    static func schoolRuns() -> MotiveBulletin {
        MotiveBulletin(headline: "The new school term has buyers asking for family cars.", budget: 6, sport: -1, collector: 0)
    }

    static func classicFeature() -> MotiveBulletin {
        MotiveBulletin(headline: "A magazine feature has brought classic sedans back into focus.", budget: 0, sport: 1, collector: 5)
    }

    static func winterStorage() -> MotiveBulletin {
        MotiveBulletin(headline: "Storage bookings have cooled the collector market.", budget: 2, sport: -2, collector: -5)
    }

    static func sprintSeries() -> MotiveBulletin {
        MotiveBulletin(headline: "A local sprint series is recruiting new drivers.", budget: 0, sport: 6, collector: -1)
    }

    static func fuelBudgets() -> MotiveBulletin {
        MotiveBulletin(headline: "Households watching fuel costs are shopping in the budget segment.", budget: 5, sport: -3, collector: 0)
    }

    static func garageLeases() -> MotiveBulletin {
        MotiveBulletin(headline: "Tighter garage space is softening demand for hobby cars.", budget: 3, sport: -2, collector: -4)
    }

    static func eveningCruise() -> MotiveBulletin {
        MotiveBulletin(headline: "An evening cruise attracts buyers for classic and sporting cars.", budget: 0, sport: 3, collector: 5)
    }

    static func campusMove() -> MotiveBulletin {
        MotiveBulletin(headline: "Students moving into town are comparing inexpensive hatchbacks.", budget: 7, sport: -2, collector: 0)
    }

    static func longWeekend() -> MotiveBulletin {
        MotiveBulletin(headline: "Long-weekend plans have pushed touring coupes up the list.", budget: 1, sport: 4, collector: 2)
    }

    static func partsSupply() -> MotiveBulletin {
        MotiveBulletin(headline: "A fresh supply of restoration parts lifts confidence in classics.", budget: 0, sport: 1, collector: 6)
    }

    static func tradeArrivals() -> MotiveBulletin {
        MotiveBulletin(headline: "Fresh trade-ins are giving daily-driver buyers more choice.", budget: -4, sport: 1, collector: 1)
    }

    static func roadReopening() -> MotiveBulletin {
        MotiveBulletin(headline: "A scenic road reopening adds interest in sporty summer cars.", budget: 0, sport: 5, collector: 3)
    }

    static func ownerGathering() -> MotiveBulletin {
        MotiveBulletin(headline: "An owners' gathering has put older coupes on buyers' radar.", budget: 0, sport: 3, collector: 4)
    }

    static func insuranceShift() -> MotiveBulletin {
        MotiveBulletin(headline: "Higher insurance quotes have cooled sports-car bidding.", budget: 2, sport: -5, collector: 0)
    }

    static func urbanParking() -> MotiveBulletin {
        MotiveBulletin(headline: "Smaller commuter cars are attracting interest in town.", budget: 4, sport: -1, collector: -1)
    }

    static func enduranceNews() -> MotiveBulletin {
        MotiveBulletin(headline: "A well-attended endurance event is drawing sporting buyers.", budget: -1, sport: 6, collector: 1)
    }

    static func restorationShow() -> MotiveBulletin {
        MotiveBulletin(headline: "A restoration show is bringing collector buyers to the district.", budget: 0, sport: 0, collector: 7)
    }

    static func rentalReturns() -> MotiveBulletin {
        MotiveBulletin(headline: "A wave of fleet returns has softened the budget market.", budget: -5, sport: -1, collector: 1)
    }

    static func workshopAdvice() -> MotiveBulletin {
        MotiveBulletin(headline: "Shoppers are paying closer attention to recent maintenance.", budget: 2, sport: 1, collector: 0)
    }

    static func coastalTrip() -> MotiveBulletin {
        MotiveBulletin(headline: "Buyers planning coastal drives are looking at weekend coupes.", budget: 0, sport: 4, collector: 3)
    }

    static func estateShortage() -> MotiveBulletin {
        MotiveBulletin(headline: "A short supply of good everyday estates is driving trade prices.", budget: 6, sport: 0, collector: -1)
    }

    static func privateSale() -> MotiveBulletin {
        MotiveBulletin(headline: "Strong private sales have raised expectations for older sedans.", budget: 0, sport: 1, collector: 5)
    }

    static func clubHolidays() -> MotiveBulletin {
        MotiveBulletin(headline: "Several sports clubs have started their annual touring season.", budget: -1, sport: 5, collector: 3)
    }

    static func quietForecourt() -> MotiveBulletin {
        MotiveBulletin(headline: "A quiet day gives buyers more negotiating room across the lot.", budget: -2, sport: -3, collector: -2)
    }

    static func railWorks() -> MotiveBulletin {
        MotiveBulletin(headline: "Local rail works have sent commuters looking for daily drivers.", budget: 5, sport: -1, collector: 0)
    }

    static func vintageRally() -> MotiveBulletin {
        MotiveBulletin(headline: "Registrations for a vintage rally are filling up.", budget: 0, sport: 1, collector: 7)
    }

    static func sportArrivals() -> MotiveBulletin {
        MotiveBulletin(headline: "New sporting inventory is giving coupe buyers room to bargain.", budget: 0, sport: -4, collector: 1)
    }

    static func familyTravel() -> MotiveBulletin {
        MotiveBulletin(headline: "School holidays are bringing family-car buyers to the exchange.", budget: 4, sport: 1, collector: 0)
    }

    static func eveningAuction() -> MotiveBulletin {
        MotiveBulletin(headline: "An evening auction has drawn specialist buyers into the area.", budget: -1, sport: 2, collector: 4)
    }

    static func serviceSeason() -> MotiveBulletin {
        MotiveBulletin(headline: "Buyers preparing for winter are favoring everyday cars.", budget: 4, sport: -2, collector: -3)
    }

    static func newLicenses() -> MotiveBulletin {
        MotiveBulletin(headline: "Newly licensed drivers are comparing first-car prices.", budget: 7, sport: -2, collector: -1)
    }

    static func independentShow() -> MotiveBulletin {
        MotiveBulletin(headline: "An independent motor show has lifted interest across all segments.", budget: 2, sport: 3, collector: 4)
    }
}
