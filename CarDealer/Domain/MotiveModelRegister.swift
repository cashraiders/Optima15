enum MotiveModelRegister {
    static let all: [MotiveEdition] = [
        vesperSprintBase(), calderEstateBase(), alderFortyBase(), finchMetroBase(),
        orlanGTBase(), lindenSixBase(), vesperSprintS(), calderEstateTouring(),
        alderFortyGL(), finchMetroCity(), orlanGTS(), lindenSixContinental(),
        vesperSprintTouring(), calderEstateLX(), alderFortyGrand(), finchMetroS(),
        orlanGTTouring(), lindenSixClub(), vesperSprintClub(), calderEstateSE(),
        alderFortyDiplomat(), finchMetroUrban(), orlanGTTrack(), lindenSixTouring(),
        vesperSprintRallye(), calderEstateBusiness(), alderFortyS(), finchMetroPlus(),
        orlanGTSport(), lindenSixGrand(), vesperSprintStrada(), calderEstateTrail(),
        alderFortyTouring(), finchMetroLX(), orlanGTRoad(), lindenSixRally(),
        vesperSprintGT(), calderEstateUrban(), alderFortyRegent(), finchMetroCross(),
        orlanGTRS(), lindenSixRoyal(), vesperSprintGTS(), calderEstateGrand(),
        alderFortyExecutive(), finchMetroEdge(), orlanGTClub(), lindenSixDeluxe(),
        vesperSprintTwinCam(), calderEstateComfort(), alderFortyClassic(), finchMetroActive(),
        orlanGTGTX(), lindenSixClassic(), vesperSprintRoadsport(), calderEstateSelect(),
        alderFortyCapital(), finchMetroNorth(), orlanGTGrand(), lindenSixEuropa(),
        vesperSprintLimited(), calderEstateField(), alderFortyContinental(), finchMetroEdition(),
        orlanGTVector(), lindenSixVelour(), vesperSprintEuropa(), calderEstateLuxe(),
        alderFortyLimited(), finchMetroFleet(), orlanGTPerformance(), lindenSixDiplomat(),
        vesperSprintSportline(), calderEstateClassic(), alderFortyHeritage(), finchMetroClassic(),
        orlanGTSprint(), lindenSixVeloce(), vesperSprintAnniversary(), calderEstateNorth(),
        alderFortySport(), finchMetroStreet(), orlanGTVantage(), lindenSixRegal(),
        vesperSprintGrandTouring(), calderEstateExecutive(), alderFortyPremier(), finchMetroCommuter(),
        orlanGTSportline(), lindenSixRoadmaster(), vesperSprintFinale(), calderEstateFamily(),
        alderFortySignature(), finchMetroTour(), orlanGTFinalSeries(), lindenSixFarewell(),
    ]

    static func vesperSprintBase() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint",
            year: 1986,
            specialty: .sport,
            value: 26800,
            mileage: 68400,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateBase() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate",
            year: 2018,
            specialty: .budget,
            value: 13400,
            mileage: 86750,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyBase() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty",
            year: 1992,
            specialty: .collector,
            value: 18200,
            mileage: 97800,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroBase() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro",
            year: 2012,
            specialty: .budget,
            value: 7700,
            mileage: 96700,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTBase() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT",
            year: 2008,
            specialty: .sport,
            value: 22400,
            mileage: 81000,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixBase() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six",
            year: 1972,
            specialty: .collector,
            value: 34700,
            mileage: 79200,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintS() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint S",
            year: 1987,
            specialty: .sport,
            value: 29500,
            mileage: 65200,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateTouring() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Touring",
            year: 2017,
            specialty: .budget,
            value: 12800,
            mileage: 91200,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyGL() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty GL",
            year: 1990,
            specialty: .collector,
            value: 17100,
            mileage: 102600,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroCity() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro City",
            year: 2011,
            specialty: .budget,
            value: 6800,
            mileage: 107300,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTS() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT S",
            year: 2009,
            specialty: .sport,
            value: 23800,
            mileage: 75100,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixContinental() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Continental",
            year: 1971,
            specialty: .collector,
            value: 35800,
            mileage: 74100,
            gearbox: "3-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintTouring() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Touring",
            year: 1986,
            specialty: .sport,
            value: 27700,
            mileage: 73100,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateLX() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate LX",
            year: 2018,
            specialty: .budget,
            value: 13700,
            mileage: 78100,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyGrand() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Grand",
            year: 1991,
            specialty: .collector,
            value: 18800,
            mileage: 90100,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroS() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro S",
            year: 2013,
            specialty: .budget,
            value: 8200,
            mileage: 91500,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTTouring() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Touring",
            year: 2007,
            specialty: .sport,
            value: 21800,
            mileage: 88400,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixClub() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Club",
            year: 1973,
            specialty: .collector,
            value: 36800,
            mileage: 71400,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintClub() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Club",
            year: 1988,
            specialty: .sport,
            value: 31600,
            mileage: 58400,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateSE() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate SE",
            year: 2019,
            specialty: .budget,
            value: 14400,
            mileage: 69200,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyDiplomat() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Diplomat",
            year: 1993,
            specialty: .collector,
            value: 21200,
            mileage: 80300,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroUrban() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Urban",
            year: 2014,
            specialty: .budget,
            value: 8700,
            mileage: 82200,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTTrack() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Track",
            year: 2010,
            specialty: .sport,
            value: 26200,
            mileage: 69500,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixTouring() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Touring",
            year: 1970,
            specialty: .collector,
            value: 33400,
            mileage: 84200,
            gearbox: "3-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintRallye() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Rallye",
            year: 1985,
            specialty: .sport,
            value: 28200,
            mileage: 80200,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateBusiness() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Business",
            year: 2017,
            specialty: .budget,
            value: 12200,
            mileage: 104200,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyS() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty S",
            year: 1992,
            specialty: .collector,
            value: 19700,
            mileage: 84200,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroPlus() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Plus",
            year: 2011,
            specialty: .budget,
            value: 7100,
            mileage: 103800,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTSport() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Sport",
            year: 2006,
            specialty: .sport,
            value: 20700,
            mileage: 95200,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixGrand() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Grand",
            year: 1974,
            specialty: .collector,
            value: 38200,
            mileage: 68700,
            gearbox: "3-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintStrada() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Strada",
            year: 1984,
            specialty: .sport,
            value: 25700,
            mileage: 91500,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateTrail() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Trail",
            year: 2020,
            specialty: .budget,
            value: 15700,
            mileage: 68500,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyTouring() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Touring",
            year: 1989,
            specialty: .collector,
            value: 16700,
            mileage: 112300,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroLX() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro LX",
            year: 2013,
            specialty: .budget,
            value: 8600,
            mileage: 85200,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTRoad() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Road",
            year: 2009,
            specialty: .sport,
            value: 24100,
            mileage: 74400,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixRally() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Rally",
            year: 1971,
            specialty: .collector,
            value: 37400,
            mileage: 76300,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintGT() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint GT",
            year: 1989,
            specialty: .sport,
            value: 32500,
            mileage: 61700,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateUrban() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Urban",
            year: 2016,
            specialty: .budget,
            value: 11200,
            mileage: 116300,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyRegent() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Regent",
            year: 1994,
            specialty: .collector,
            value: 21800,
            mileage: 76800,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroCross() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Cross",
            year: 2014,
            specialty: .budget,
            value: 9100,
            mileage: 81100,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTRS() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT RS",
            year: 2011,
            specialty: .sport,
            value: 28600,
            mileage: 62700,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixRoyal() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Royal",
            year: 1973,
            specialty: .collector,
            value: 38800,
            mileage: 62800,
            gearbox: "3-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintGTS() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint GTS",
            year: 1990,
            specialty: .sport,
            value: 33800,
            mileage: 54300,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateGrand() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Grand",
            year: 2019,
            specialty: .budget,
            value: 14900,
            mileage: 70300,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyExecutive() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Executive",
            year: 1991,
            specialty: .collector,
            value: 19300,
            mileage: 86700,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroEdge() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Edge",
            year: 2012,
            specialty: .budget,
            value: 7900,
            mileage: 95300,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTClub() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Club",
            year: 2008,
            specialty: .sport,
            value: 23200,
            mileage: 78400,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixDeluxe() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Deluxe",
            year: 1972,
            specialty: .collector,
            value: 36300,
            mileage: 73900,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintTwinCam() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Twin Cam",
            year: 1985,
            specialty: .sport,
            value: 27900,
            mileage: 74200,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateComfort() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Comfort",
            year: 2018,
            specialty: .budget,
            value: 13200,
            mileage: 93400,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyClassic() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Classic",
            year: 1988,
            specialty: .collector,
            value: 16200,
            mileage: 117200,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroActive() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Active",
            year: 2015,
            specialty: .budget,
            value: 9700,
            mileage: 73900,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTGTX() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT GTX",
            year: 2010,
            specialty: .sport,
            value: 27700,
            mileage: 66400,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixClassic() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Classic",
            year: 1969,
            specialty: .collector,
            value: 33200,
            mileage: 89200,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintRoadsport() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Roadsport",
            year: 1987,
            specialty: .sport,
            value: 30500,
            mileage: 66500,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateSelect() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Select",
            year: 2020,
            specialty: .budget,
            value: 16200,
            mileage: 66800,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyCapital() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Capital",
            year: 1993,
            specialty: .collector,
            value: 20600,
            mileage: 79300,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroNorth() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro North",
            year: 2013,
            specialty: .budget,
            value: 8500,
            mileage: 92600,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTGrand() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Grand",
            year: 2011,
            specialty: .sport,
            value: 26500,
            mileage: 68800,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixEuropa() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Europa",
            year: 1974,
            specialty: .collector,
            value: 39300,
            mileage: 61200,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintLimited() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Limited",
            year: 1989,
            specialty: .sport,
            value: 34100,
            mileage: 49200,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateField() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Field",
            year: 2017,
            specialty: .budget,
            value: 12600,
            mileage: 103800,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyContinental() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Continental",
            year: 1990,
            specialty: .collector,
            value: 18500,
            mileage: 94700,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroEdition() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Edition",
            year: 2014,
            specialty: .budget,
            value: 9300,
            mileage: 79700,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTVector() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Vector",
            year: 2007,
            specialty: .sport,
            value: 22300,
            mileage: 83200,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixVelour() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Velour",
            year: 1970,
            specialty: .collector,
            value: 34600,
            mileage: 80500,
            gearbox: "3-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintEuropa() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Europa",
            year: 1984,
            specialty: .sport,
            value: 24900,
            mileage: 88100,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateLuxe() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Luxe",
            year: 2021,
            specialty: .budget,
            value: 17100,
            mileage: 57100,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyLimited() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Limited",
            year: 1994,
            specialty: .collector,
            value: 22700,
            mileage: 70300,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroFleet() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Fleet",
            year: 2010,
            specialty: .budget,
            value: 6100,
            mileage: 122800,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTPerformance() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Performance",
            year: 2012,
            specialty: .sport,
            value: 29800,
            mileage: 58200,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixDiplomat() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Diplomat",
            year: 1975,
            specialty: .collector,
            value: 40700,
            mileage: 59400,
            gearbox: "3-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintSportline() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Sportline",
            year: 1988,
            specialty: .sport,
            value: 30600,
            mileage: 62600,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateClassic() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Classic",
            year: 2016,
            specialty: .budget,
            value: 11600,
            mileage: 106300,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyHeritage() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Heritage",
            year: 1989,
            specialty: .collector,
            value: 17800,
            mileage: 98100,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroClassic() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Classic",
            year: 2010,
            specialty: .budget,
            value: 6600,
            mileage: 113500,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTSprint() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Sprint",
            year: 2009,
            specialty: .sport,
            value: 25300,
            mileage: 70000,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixVeloce() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Veloce",
            year: 1972,
            specialty: .collector,
            value: 38100,
            mileage: 69300,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintAnniversary() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Anniversary",
            year: 1991,
            specialty: .sport,
            value: 36400,
            mileage: 51300,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateNorth() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate North",
            year: 2019,
            specialty: .budget,
            value: 14300,
            mileage: 79600,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortySport() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Sport",
            year: 1992,
            specialty: .collector,
            value: 20200,
            mileage: 88300,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroStreet() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Street",
            year: 2012,
            specialty: .budget,
            value: 7600,
            mileage: 99900,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTVantage() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Vantage",
            year: 2010,
            specialty: .sport,
            value: 26700,
            mileage: 69100,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixRegal() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Regal",
            year: 1974,
            specialty: .collector,
            value: 39700,
            mileage: 64300,
            gearbox: "3-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintGrandTouring() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Grand Touring",
            year: 1990,
            specialty: .sport,
            value: 33200,
            mileage: 57300,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateExecutive() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Executive",
            year: 2021,
            specialty: .budget,
            value: 17300,
            mileage: 52800,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortyPremier() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Premier",
            year: 1993,
            specialty: .collector,
            value: 21900,
            mileage: 75100,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroCommuter() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Commuter",
            year: 2011,
            specialty: .budget,
            value: 6900,
            mileage: 111900,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTSportline() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Sportline",
            year: 2011,
            specialty: .sport,
            value: 28000,
            mileage: 63800,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixRoadmaster() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Roadmaster",
            year: 1973,
            specialty: .collector,
            value: 37600,
            mileage: 67100,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }

    static func vesperSprintFinale() -> MotiveEdition {
        MotiveEdition(
            name: "Vesper Sprint Finale",
            year: 1991,
            specialty: .sport,
            value: 35200,
            mileage: 56500,
            gearbox: "5-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sport coupe",
            image: "hero-sprint"
        )
    }

    static func calderEstateFamily() -> MotiveEdition {
        MotiveEdition(
            name: "Calder Estate Family",
            year: 2020,
            specialty: .budget,
            value: 15100,
            mileage: 71400,
            gearbox: "6-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Estate",
            image: "calder-estate"
        )
    }

    static func alderFortySignature() -> MotiveEdition {
        MotiveEdition(
            name: "Alder Forty Signature",
            year: 1994,
            specialty: .collector,
            value: 23100,
            mileage: 68700,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Classic sedan",
            image: "alder-forty"
        )
    }

    static func finchMetroTour() -> MotiveEdition {
        MotiveEdition(
            name: "Finch Metro Tour",
            year: 2015,
            specialty: .budget,
            value: 10000,
            mileage: 70400,
            gearbox: "4-speed auto",
            fuel: "Gasoline",
            bodyStyle: "Hatchback",
            image: "finch-metro"
        )
    }

    static func orlanGTFinalSeries() -> MotiveEdition {
        MotiveEdition(
            name: "Orlan GT Final Series",
            year: 2012,
            specialty: .sport,
            value: 30600,
            mileage: 55100,
            gearbox: "6-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Sports coupe",
            image: "orlan-gt"
        )
    }

    static func lindenSixFarewell() -> MotiveEdition {
        MotiveEdition(
            name: "Linden Six Farewell",
            year: 1975,
            specialty: .collector,
            value: 42300,
            mileage: 55200,
            gearbox: "4-speed manual",
            fuel: "Gasoline",
            bodyStyle: "Classic coupe",
            image: "linden-six"
        )
    }
}
