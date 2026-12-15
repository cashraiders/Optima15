enum MotiveDiagnosticAtlas {
    static let all: [MotiveFinding] = [
        valveCover(), radiatorSeam(), thermostat(), idler(),
        waterPump(), mount(), airFilter(), exhaustJoint(),
        radiatorCap(), hose(), oilPan(), vacuumLine(),
        throttle(), fuelLine(), silencer(), exhaustHanger(),
        breather(), heaterPipe(), fanShroud(), oilSwitch(),
        selectorBush(), gearboxMount(), outputSeal(), inputSeal(),
        differential(), driveFlange(), gearOil(), drainPlug(),
        shiftCable(), tunnelBoot(), transVent(), caseSeam(),
        hubSpline(), bearingHum(), fillerPlug(), linkageClip(),
        selectorSeal(), transBracket(), sealSleeve(), backlash(),
        controlArm(), shock(), wheelBearing(), brakeRotor(),
        brakeHose(), tieRod(), dropLink(), spring(),
        springPad(), handbrake(), tireMismatch(), wheelBalance(),
        alignment(), caliperGuide(), brakeFluid(), ballJoint(),
        rackBoot(), strutMount(), wheelStud(), dustShield(),
        archRust(), doorDent(), bumper(), lampLens(),
        weatherstrip(), hoodLatch(), doorHinge(), screenChip(),
        trunkSeal(), paintHaze(), mirror(), panelGap(),
        sill(), undertray(), wiperArm(), handle(),
        fuelDoor(), stoneChips(), quarterGlass(), lidStay(),
        seatBolster(), headliner(), blower(), heaterValve(),
        beltRetractor(), seatRail(), doorCard(), carpet(),
        sunVisor(), vent(), dashRattle(), pedalPad(),
        glovebox(), windowRunner(), seatFoam(), floorDrain(),
        demister(), consoleLid(), doorCheck(), rearLatch(),
        battery(), alternator(), earthStrap(), starter(),
        horn(), brakeSwitch(), lampGround(), washerPump(),
        wiperPark(), hazardRelay(), domeSwitch(), rearHeater(),
        clockFeed(), headlampPlug(), dimmer(), fuseBlock(),
        ignitionSwitch(), antenna(), cigarSocket(), bootLamp(),
    ]

    static func valveCover() -> MotiveFinding {
        MotiveFinding(
            key: "valveCover",
            title: "Weeping valve cover",
            symptom: "The back edge of the cover is wet with oil.",
            system: .engine,
            repair: MotiveWorkshopMenu.valveCover(),
            penalty: 6
        )
    }

    static func radiatorSeam() -> MotiveFinding {
        MotiveFinding(
            key: "radiatorSeam",
            title: "Radiator seam leak",
            symptom: "A pale trail runs down the lower radiator tank.",
            system: .engine,
            repair: MotiveWorkshopMenu.radiatorSeam(),
            penalty: 12
        )
    }

    static func thermostat() -> MotiveFinding {
        MotiveFinding(
            key: "thermostat",
            title: "Sticking thermostat",
            symptom: "The engine warms up slowly and the temperature needle drops on the road.",
            system: .engine,
            repair: MotiveWorkshopMenu.thermostat(),
            penalty: 7
        )
    }

    static func idler() -> MotiveFinding {
        MotiveFinding(
            key: "idler",
            title: "Rough belt idler",
            symptom: "A dry chirp rises with engine speed on the accessory side.",
            system: .engine,
            repair: MotiveWorkshopMenu.idler(),
            penalty: 7
        )
    }

    static func waterPump() -> MotiveFinding {
        MotiveFinding(
            key: "waterPump",
            title: "Seeping water pump",
            symptom: "A crust of dried coolant sits below the pump housing.",
            system: .engine,
            repair: MotiveWorkshopMenu.waterPump(),
            penalty: 13
        )
    }

    static func mount() -> MotiveFinding {
        MotiveFinding(
            key: "mount",
            title: "Collapsed engine mount",
            symptom: "The engine rocks excessively as load is applied.",
            system: .engine,
            repair: MotiveWorkshopMenu.mount(),
            penalty: 9
        )
    }

    static func airFilter() -> MotiveFinding {
        MotiveFinding(
            key: "airFilter",
            title: "Restricted air filter",
            symptom: "The filter pleats are packed with grit and the throttle feels dull.",
            system: .engine,
            repair: MotiveWorkshopMenu.airFilter(),
            penalty: 3
        )
    }

    static func exhaustJoint() -> MotiveFinding {
        MotiveFinding(
            key: "exhaustJoint",
            title: "Leaking exhaust joint",
            symptom: "A ticking noise and a soot ring are visible at the front joint.",
            system: .engine,
            repair: MotiveWorkshopMenu.exhaustJoint(),
            penalty: 6
        )
    }

    static func radiatorCap() -> MotiveFinding {
        MotiveFinding(
            key: "radiatorCap",
            title: "Weak pressure cap",
            symptom: "The cap seal is split and the expansion tank shows old overflow marks.",
            system: .engine,
            repair: MotiveWorkshopMenu.radiatorCap(),
            penalty: 4
        )
    }

    static func hose() -> MotiveFinding {
        MotiveFinding(
            key: "hose",
            title: "Soft coolant hose",
            symptom: "The upper hose bulges when the system is warm.",
            system: .engine,
            repair: MotiveWorkshopMenu.hose(),
            penalty: 8
        )
    }

    static func oilPan() -> MotiveFinding {
        MotiveFinding(
            key: "oilPan",
            title: "Leaking sump joint",
            symptom: "Fresh oil collects along the lower edge of the sump.",
            system: .engine,
            repair: MotiveWorkshopMenu.oilPan(),
            penalty: 8
        )
    }

    static func vacuumLine() -> MotiveFinding {
        MotiveFinding(
            key: "vacuumLine",
            title: "Split vacuum line",
            symptom: "A hiss at idle stops when the split hose is isolated.",
            system: .engine,
            repair: MotiveWorkshopMenu.vacuumLine(),
            penalty: 5
        )
    }

    static func throttle() -> MotiveFinding {
        MotiveFinding(
            key: "throttle",
            title: "Sticking throttle linkage",
            symptom: "The pedal returns slowly after a short throttle input.",
            system: .engine,
            repair: MotiveWorkshopMenu.throttle(),
            penalty: 7
        )
    }

    static func fuelLine() -> MotiveFinding {
        MotiveFinding(
            key: "fuelLine",
            title: "Seeping fuel connection",
            symptom: "A damp union near the fuel filter needs attention.",
            system: .engine,
            repair: MotiveWorkshopMenu.fuelLine(),
            penalty: 10
        )
    }

    static func silencer() -> MotiveFinding {
        MotiveFinding(
            key: "silencer",
            title: "Loose muffler baffle",
            symptom: "A metallic rattle comes from the rear muffler at idle.",
            system: .engine,
            repair: MotiveWorkshopMenu.silencer(),
            penalty: 5
        )
    }

    static func exhaustHanger() -> MotiveFinding {
        MotiveFinding(
            key: "exhaustHanger",
            title: "Perished exhaust hanger",
            symptom: "The tailpipe sits low and knocks against its stop.",
            system: .engine,
            repair: MotiveWorkshopMenu.exhaustHanger(),
            penalty: 4
        )
    }

    static func breather() -> MotiveFinding {
        MotiveFinding(
            key: "breather",
            title: "Blocked engine breather",
            symptom: "Residue has narrowed the crankcase breather hose.",
            system: .engine,
            repair: MotiveWorkshopMenu.breather(),
            penalty: 6
        )
    }

    static func heaterPipe() -> MotiveFinding {
        MotiveFinding(
            key: "heaterPipe",
            title: "Weeping heater pipe",
            symptom: "A coolant stain follows the pipe behind the engine.",
            system: .engine,
            repair: MotiveWorkshopMenu.heaterPipe(),
            penalty: 8
        )
    }

    static func fanShroud() -> MotiveFinding {
        MotiveFinding(
            key: "fanShroud",
            title: "Cracked fan shroud",
            symptom: "The shroud vibrates at idle and one mounting ear has split.",
            system: .engine,
            repair: MotiveWorkshopMenu.fanShroud(),
            penalty: 4
        )
    }

    static func oilSwitch() -> MotiveFinding {
        MotiveFinding(
            key: "oilSwitch",
            title: "Seeping oil pressure switch",
            symptom: "Oil is visible inside the switch connector.",
            system: .engine,
            repair: MotiveWorkshopMenu.oilSwitch(),
            penalty: 5
        )
    }

    static func selectorBush() -> MotiveFinding {
        MotiveFinding(
            key: "selectorBush",
            title: "Loose selector bush",
            symptom: "The shift lever has excess side play before engagement.",
            system: .transmission,
            repair: MotiveWorkshopMenu.selectorBush(),
            penalty: 7
        )
    }

    static func gearboxMount() -> MotiveFinding {
        MotiveFinding(
            key: "gearboxMount",
            title: "Sagging gearbox mount",
            symptom: "A dull knock appears as power is taken up.",
            system: .transmission,
            repair: MotiveWorkshopMenu.gearboxMount(),
            penalty: 8
        )
    }

    static func outputSeal() -> MotiveFinding {
        MotiveFinding(
            key: "outputSeal",
            title: "Output seal leak",
            symptom: "A fresh oil ring surrounds the transmission output.",
            system: .transmission,
            repair: MotiveWorkshopMenu.outputSeal(),
            penalty: 9
        )
    }

    static func inputSeal() -> MotiveFinding {
        MotiveFinding(
            key: "inputSeal",
            title: "Input seal seepage",
            symptom: "Fluid is collecting at the lower bellhousing seam.",
            system: .transmission,
            repair: MotiveWorkshopMenu.inputSeal(),
            penalty: 12
        )
    }

    static func differential() -> MotiveFinding {
        MotiveFinding(
            key: "differential",
            title: "Noisy final drive",
            symptom: "A steady whine changes pitch between load and overrun.",
            system: .transmission,
            repair: MotiveWorkshopMenu.differential(),
            penalty: 15
        )
    }

    static func driveFlange() -> MotiveFinding {
        MotiveFinding(
            key: "driveFlange",
            title: "Loose drive flange",
            symptom: "The drivetrain takes up with a small clunk at low speed.",
            system: .transmission,
            repair: MotiveWorkshopMenu.driveFlange(),
            penalty: 9
        )
    }

    static func gearOil() -> MotiveFinding {
        MotiveFinding(
            key: "gearOil",
            title: "Aged gear oil",
            symptom: "A service sample contains discolored oil without fresh service records.",
            system: .transmission,
            repair: MotiveWorkshopMenu.gearOil(),
            penalty: 5
        )
    }

    static func drainPlug() -> MotiveFinding {
        MotiveFinding(
            key: "drainPlug",
            title: "Stripped drain plug",
            symptom: "A stain is visible around a rounded transmission drain plug.",
            system: .transmission,
            repair: MotiveWorkshopMenu.drainPlug(),
            penalty: 5
        )
    }

    static func shiftCable() -> MotiveFinding {
        MotiveFinding(
            key: "shiftCable",
            title: "Dragging shift cable",
            symptom: "The shifter feels stiff through its travel with the engine off.",
            system: .transmission,
            repair: MotiveWorkshopMenu.shiftCable(),
            penalty: 8
        )
    }

    static func tunnelBoot() -> MotiveFinding {
        MotiveFinding(
            key: "tunnelBoot",
            title: "Split selector boot",
            symptom: "Road noise and heat enter through gaps at the base of the shifter.",
            system: .transmission,
            repair: MotiveWorkshopMenu.tunnelBoot(),
            penalty: 4
        )
    }

    static func transVent() -> MotiveFinding {
        MotiveFinding(
            key: "transVent",
            title: "Blocked transmission vent",
            symptom: "Oil mist is collecting around the gearbox vent.",
            system: .transmission,
            repair: MotiveWorkshopMenu.transVent(),
            penalty: 5
        )
    }

    static func caseSeam() -> MotiveFinding {
        MotiveFinding(
            key: "caseSeam",
            title: "Damp transmission casing",
            symptom: "The casing joint shows a fresh trail after the test drive.",
            system: .transmission,
            repair: MotiveWorkshopMenu.caseSeam(),
            penalty: 11
        )
    }

    static func hubSpline() -> MotiveFinding {
        MotiveFinding(
            key: "hubSpline",
            title: "Worn drive spline",
            symptom: "There is rotational play where drive meets the wheel hub.",
            system: .transmission,
            repair: MotiveWorkshopMenu.hubSpline(),
            penalty: 11
        )
    }

    static func bearingHum() -> MotiveFinding {
        MotiveFinding(
            key: "bearingHum",
            title: "Final drive bearing hum",
            symptom: "A hum follows road speed and persists in a coast test.",
            system: .transmission,
            repair: MotiveWorkshopMenu.bearingHum(),
            penalty: 10
        )
    }

    static func fillerPlug() -> MotiveFinding {
        MotiveFinding(
            key: "fillerPlug",
            title: "Seeping filler plug",
            symptom: "The filler plug sealing face leaves a fresh droplet after driving.",
            system: .transmission,
            repair: MotiveWorkshopMenu.fillerPlug(),
            penalty: 4
        )
    }

    static func linkageClip() -> MotiveFinding {
        MotiveFinding(
            key: "linkageClip",
            title: "Missing linkage retainer",
            symptom: "The selector linkage has migrated sideways at its mounting pin.",
            system: .transmission,
            repair: MotiveWorkshopMenu.linkageClip(),
            penalty: 5
        )
    }

    static func selectorSeal() -> MotiveFinding {
        MotiveFinding(
            key: "selectorSeal",
            title: "Leaking selector shaft",
            symptom: "Oil is tracking down the shaft from the selector seal.",
            system: .transmission,
            repair: MotiveWorkshopMenu.selectorSeal(),
            penalty: 7
        )
    }

    static func transBracket() -> MotiveFinding {
        MotiveFinding(
            key: "transBracket",
            title: "Cracked support bracket",
            symptom: "A hairline crack is visible at a transmission support ear.",
            system: .transmission,
            repair: MotiveWorkshopMenu.transBracket(),
            penalty: 10
        )
    }

    static func sealSleeve() -> MotiveFinding {
        MotiveFinding(
            key: "sealSleeve",
            title: "Grooved sealing sleeve",
            symptom: "A polished groove at the output shaft has damaged the sealing lip.",
            system: .transmission,
            repair: MotiveWorkshopMenu.sealSleeve(),
            penalty: 8
        )
    }

    static func backlash() -> MotiveFinding {
        MotiveFinding(
            key: "backlash",
            title: "Excessive gear backlash",
            symptom: "A sharp click is present when the driveline changes direction.",
            system: .transmission,
            repair: MotiveWorkshopMenu.backlash(),
            penalty: 12
        )
    }

    static func controlArm() -> MotiveFinding {
        MotiveFinding(
            key: "controlArm",
            title: "Worn control arm bush",
            symptom: "The front wheel moves back under braking.",
            system: .chassis,
            repair: MotiveWorkshopMenu.controlArm(),
            penalty: 9
        )
    }

    static func shock() -> MotiveFinding {
        MotiveFinding(
            key: "shock",
            title: "Leaking shock absorber",
            symptom: "One damper body is wet and the corner rebounds twice.",
            system: .chassis,
            repair: MotiveWorkshopMenu.shock(),
            penalty: 12
        )
    }

    static func wheelBearing() -> MotiveFinding {
        MotiveFinding(
            key: "wheelBearing",
            title: "Rough wheel bearing",
            symptom: "A growl becomes louder when the suspension is loaded in a bend.",
            system: .chassis,
            repair: MotiveWorkshopMenu.wheelBearing(),
            penalty: 10
        )
    }

    static func brakeRotor() -> MotiveFinding {
        MotiveFinding(
            key: "brakeRotor",
            title: "Scored brake rotors",
            symptom: "Deep grooves cross the front discs and the pedal pulses.",
            system: .chassis,
            repair: MotiveWorkshopMenu.brakeRotor(),
            penalty: 10
        )
    }

    static func brakeHose() -> MotiveFinding {
        MotiveFinding(
            key: "brakeHose",
            title: "Cracked brake hose",
            symptom: "The outer rubber has opened at a flexible hose bend.",
            system: .chassis,
            repair: MotiveWorkshopMenu.brakeHose(),
            penalty: 10
        )
    }

    static func tieRod() -> MotiveFinding {
        MotiveFinding(
            key: "tieRod",
            title: "Loose tie rod end",
            symptom: "There is visible play at the outer steering joint.",
            system: .chassis,
            repair: MotiveWorkshopMenu.tieRod(),
            penalty: 10
        )
    }

    static func dropLink() -> MotiveFinding {
        MotiveFinding(
            key: "dropLink",
            title: "Noisy anti-roll link",
            symptom: "A short rattle comes from the front axle on broken pavement.",
            system: .chassis,
            repair: MotiveWorkshopMenu.dropLink(),
            penalty: 6
        )
    }

    static func spring() -> MotiveFinding {
        MotiveFinding(
            key: "spring",
            title: "Broken coil end",
            symptom: "The bottom spring seat holds a loose end coil.",
            system: .chassis,
            repair: MotiveWorkshopMenu.spring(),
            penalty: 12
        )
    }

    static func springPad() -> MotiveFinding {
        MotiveFinding(
            key: "springPad",
            title: "Perished spring pad",
            symptom: "The spring seat squeaks and its rubber pad has split.",
            system: .chassis,
            repair: MotiveWorkshopMenu.springPad(),
            penalty: 5
        )
    }

    static func handbrake() -> MotiveFinding {
        MotiveFinding(
            key: "handbrake",
            title: "Stretched parking cable",
            symptom: "The parking brake lever travels nearly to its stop.",
            system: .chassis,
            repair: MotiveWorkshopMenu.handbrake(),
            penalty: 7
        )
    }

    static func tireMismatch() -> MotiveFinding {
        MotiveFinding(
            key: "tireMismatch",
            title: "Mismatched axle tires",
            symptom: "The two tires on one axle have different tread patterns and wear.",
            system: .chassis,
            repair: MotiveWorkshopMenu.tireMismatch(),
            penalty: 9
        )
    }

    static func wheelBalance() -> MotiveFinding {
        MotiveFinding(
            key: "wheelBalance",
            title: "Wheel imbalance",
            symptom: "A steering wheel vibration appears at cruising speed.",
            system: .chassis,
            repair: MotiveWorkshopMenu.wheelBalance(),
            penalty: 4
        )
    }

    static func alignment() -> MotiveFinding {
        MotiveFinding(
            key: "alignment",
            title: "Toe alignment drift",
            symptom: "The front tires show feathering along their inner shoulders.",
            system: .chassis,
            repair: MotiveWorkshopMenu.alignment(),
            penalty: 6
        )
    }

    static func caliperGuide() -> MotiveFinding {
        MotiveFinding(
            key: "caliperGuide",
            title: "Seized caliper guide",
            symptom: "The inner brake pad is worn much faster than the outer pad.",
            system: .chassis,
            repair: MotiveWorkshopMenu.caliperGuide(),
            penalty: 8
        )
    }

    static func brakeFluid() -> MotiveFinding {
        MotiveFinding(
            key: "brakeFluid",
            title: "Overdue brake fluid",
            symptom: "The fluid sample is dark and fails the moisture test.",
            system: .chassis,
            repair: MotiveWorkshopMenu.brakeFluid(),
            penalty: 6
        )
    }

    static func ballJoint() -> MotiveFinding {
        MotiveFinding(
            key: "ballJoint",
            title: "Worn ball joint",
            symptom: "The lower joint has measurable movement under load.",
            system: .chassis,
            repair: MotiveWorkshopMenu.ballJoint(),
            penalty: 10
        )
    }

    static func rackBoot() -> MotiveFinding {
        MotiveFinding(
            key: "rackBoot",
            title: "Torn steering rack boot",
            symptom: "A split bellows has exposed the inner steering joint.",
            system: .chassis,
            repair: MotiveWorkshopMenu.rackBoot(),
            penalty: 6
        )
    }

    static func strutMount() -> MotiveFinding {
        MotiveFinding(
            key: "strutMount",
            title: "Noisy strut mount",
            symptom: "The front spring winds and releases as the wheel turns.",
            system: .chassis,
            repair: MotiveWorkshopMenu.strutMount(),
            penalty: 9
        )
    }

    static func wheelStud() -> MotiveFinding {
        MotiveFinding(
            key: "wheelStud",
            title: "Damaged wheel fastener",
            symptom: "One fastener has damaged threads and uneven seating marks.",
            system: .chassis,
            repair: MotiveWorkshopMenu.wheelStud(),
            penalty: 6
        )
    }

    static func dustShield() -> MotiveFinding {
        MotiveFinding(
            key: "dustShield",
            title: "Bent brake shield",
            symptom: "A light scrape follows wheel speed and stops when the shield is moved.",
            system: .chassis,
            repair: MotiveWorkshopMenu.dustShield(),
            penalty: 4
        )
    }

    static func archRust() -> MotiveFinding {
        MotiveFinding(
            key: "archRust",
            title: "Wheel arch corrosion",
            symptom: "Bubbling paint traces the folded edge of the rear arch.",
            system: .body,
            repair: MotiveWorkshopMenu.archRust(),
            penalty: 12
        )
    }

    static func doorDent() -> MotiveFinding {
        MotiveFinding(
            key: "doorDent",
            title: "Door skin dent",
            symptom: "A long crease distorts the reflection below the beltline.",
            system: .body,
            repair: MotiveWorkshopMenu.doorDent(),
            penalty: 7
        )
    }

    static func bumper() -> MotiveFinding {
        MotiveFinding(
            key: "bumper",
            title: "Scuffed bumper corner",
            symptom: "The outer corner has exposed primer from a parking scrape.",
            system: .body,
            repair: MotiveWorkshopMenu.bumper(),
            penalty: 5
        )
    }

    static func lampLens() -> MotiveFinding {
        MotiveFinding(
            key: "lampLens",
            title: "Cracked lamp lens",
            symptom: "A crack in the rear lamp has let moisture into the housing.",
            system: .body,
            repair: MotiveWorkshopMenu.lampLens(),
            penalty: 5
        )
    }

    static func weatherstrip() -> MotiveFinding {
        MotiveFinding(
            key: "weatherstrip",
            title: "Shrunken door seal",
            symptom: "A daylight gap at the upper seal creates wind noise.",
            system: .body,
            repair: MotiveWorkshopMenu.weatherstrip(),
            penalty: 5
        )
    }

    static func hoodLatch() -> MotiveFinding {
        MotiveFinding(
            key: "hoodLatch",
            title: "Sticking hood latch",
            symptom: "The hood needs a second pull before the latch releases.",
            system: .body,
            repair: MotiveWorkshopMenu.hoodLatch(),
            penalty: 6
        )
    }

    static func doorHinge() -> MotiveFinding {
        MotiveFinding(
            key: "doorHinge",
            title: "Sagging door hinge",
            symptom: "The door drops as it comes off the striker.",
            system: .body,
            repair: MotiveWorkshopMenu.doorHinge(),
            penalty: 7
        )
    }

    static func screenChip() -> MotiveFinding {
        MotiveFinding(
            key: "screenChip",
            title: "Starred windshield",
            symptom: "A stone impact has left a short star in the windshield.",
            system: .body,
            repair: MotiveWorkshopMenu.screenChip(),
            penalty: 8
        )
    }

    static func trunkSeal() -> MotiveFinding {
        MotiveFinding(
            key: "trunkSeal",
            title: "Leaking trunk seal",
            symptom: "Water marks and a flattened seal line the luggage aperture.",
            system: .body,
            repair: MotiveWorkshopMenu.trunkSeal(),
            penalty: 6
        )
    }

    static func paintHaze() -> MotiveFinding {
        MotiveFinding(
            key: "paintHaze",
            title: "Oxidized upper paint",
            symptom: "The roof finish looks chalky under direct light.",
            system: .body,
            repair: MotiveWorkshopMenu.paintHaze(),
            penalty: 5
        )
    }

    static func mirror() -> MotiveFinding {
        MotiveFinding(
            key: "mirror",
            title: "Loose mirror base",
            symptom: "The side mirror moves at its mount over rough roads.",
            system: .body,
            repair: MotiveWorkshopMenu.mirror(),
            penalty: 4
        )
    }

    static func panelGap() -> MotiveFinding {
        MotiveFinding(
            key: "panelGap",
            title: "Uneven panel fit",
            symptom: "The hood sits high at one corner against an adjacent fender.",
            system: .body,
            repair: MotiveWorkshopMenu.panelGap(),
            penalty: 5
        )
    }

    static func sill() -> MotiveFinding {
        MotiveFinding(
            key: "sill",
            title: "Corroded sill edge",
            symptom: "The sill flange is soft under a patch of lifting undercoat.",
            system: .body,
            repair: MotiveWorkshopMenu.sill(),
            penalty: 14
        )
    }

    static func undertray() -> MotiveFinding {
        MotiveFinding(
            key: "undertray",
            title: "Loose splash panel",
            symptom: "A panel below the nose has lost two fasteners and flexes on the road.",
            system: .body,
            repair: MotiveWorkshopMenu.undertray(),
            penalty: 4
        )
    }

    static func wiperArm() -> MotiveFinding {
        MotiveFinding(
            key: "wiperArm",
            title: "Weak wiper arm spring",
            symptom: "The blade lifts away from the screen through part of its sweep.",
            system: .body,
            repair: MotiveWorkshopMenu.wiperArm(),
            penalty: 4
        )
    }

    static func handle() -> MotiveFinding {
        MotiveFinding(
            key: "handle",
            title: "Stiff exterior door handle",
            symptom: "The handle sticks out slightly after the door unlatches.",
            system: .body,
            repair: MotiveWorkshopMenu.handle(),
            penalty: 5
        )
    }

    static func fuelDoor() -> MotiveFinding {
        MotiveFinding(
            key: "fuelDoor",
            title: "Bent fuel filler flap",
            symptom: "The flap binds on the body and its hinge pin has play.",
            system: .body,
            repair: MotiveWorkshopMenu.fuelDoor(),
            penalty: 3
        )
    }

    static func stoneChips() -> MotiveFinding {
        MotiveFinding(
            key: "stoneChips",
            title: "Stone-chipped nose",
            symptom: "Primer is visible in a cluster of chips along the hood edge.",
            system: .body,
            repair: MotiveWorkshopMenu.stoneChips(),
            penalty: 5
        )
    }

    static func quarterGlass() -> MotiveFinding {
        MotiveFinding(
            key: "quarterGlass",
            title: "Loose quarter glass seal",
            symptom: "Water enters near the corner when the glass seal is tested.",
            system: .body,
            repair: MotiveWorkshopMenu.quarterGlass(),
            penalty: 6
        )
    }

    static func lidStay() -> MotiveFinding {
        MotiveFinding(
            key: "lidStay",
            title: "Weak trunk lid support",
            symptom: "The luggage lid falls from its fully open position.",
            system: .body,
            repair: MotiveWorkshopMenu.lidStay(),
            penalty: 4
        )
    }

    static func seatBolster() -> MotiveFinding {
        MotiveFinding(
            key: "seatBolster",
            title: "Split seat bolster",
            symptom: "The driver's seat seam has opened on the outer bolster.",
            system: .cabin,
            repair: MotiveWorkshopMenu.seatBolster(),
            penalty: 6
        )
    }

    static func headliner() -> MotiveFinding {
        MotiveFinding(
            key: "headliner",
            title: "Drooping headliner",
            symptom: "The roof lining has separated over the rear seats.",
            system: .cabin,
            repair: MotiveWorkshopMenu.headliner(),
            penalty: 6
        )
    }

    static func blower() -> MotiveFinding {
        MotiveFinding(
            key: "blower",
            title: "Noisy heater blower",
            symptom: "The fan rattles and airflow drops at medium speed.",
            system: .cabin,
            repair: MotiveWorkshopMenu.blower(),
            penalty: 7
        )
    }

    static func heaterValve() -> MotiveFinding {
        MotiveFinding(
            key: "heaterValve",
            title: "Jammed heater control",
            symptom: "Vent temperature stays warm throughout the control range.",
            system: .cabin,
            repair: MotiveWorkshopMenu.heaterValve(),
            penalty: 6
        )
    }

    static func beltRetractor() -> MotiveFinding {
        MotiveFinding(
            key: "beltRetractor",
            title: "Slow seat belt retraction",
            symptom: "The front belt does not return fully without a helping hand.",
            system: .cabin,
            repair: MotiveWorkshopMenu.beltRetractor(),
            penalty: 9
        )
    }

    static func seatRail() -> MotiveFinding {
        MotiveFinding(
            key: "seatRail",
            title: "Binding seat rail",
            symptom: "The driver's seat sticks halfway along its adjustment track.",
            system: .cabin,
            repair: MotiveWorkshopMenu.seatRail(),
            penalty: 5
        )
    }

    static func doorCard() -> MotiveFinding {
        MotiveFinding(
            key: "doorCard",
            title: "Loose door trim",
            symptom: "The door panel lifts at its lower edge as the door closes.",
            system: .cabin,
            repair: MotiveWorkshopMenu.doorCard(),
            penalty: 3
        )
    }

    static func carpet() -> MotiveFinding {
        MotiveFinding(
            key: "carpet",
            title: "Damp floor insulation",
            symptom: "The front carpet feels wet around an old bulkhead grommet.",
            system: .cabin,
            repair: MotiveWorkshopMenu.carpet(),
            penalty: 6
        )
    }

    static func sunVisor() -> MotiveFinding {
        MotiveFinding(
            key: "sunVisor",
            title: "Loose sun visor hinge",
            symptom: "The visor drops into view over uneven surfaces.",
            system: .cabin,
            repair: MotiveWorkshopMenu.sunVisor(),
            penalty: 3
        )
    }

    static func vent() -> MotiveFinding {
        MotiveFinding(
            key: "vent",
            title: "Broken vent louvers",
            symptom: "A dash vent will not hold its direction.",
            system: .cabin,
            repair: MotiveWorkshopMenu.vent(),
            penalty: 3
        )
    }

    static func dashRattle() -> MotiveFinding {
        MotiveFinding(
            key: "dashRattle",
            title: "Dashboard trim rattle",
            symptom: "A buzz over rough pavement stops when the trim is held.",
            system: .cabin,
            repair: MotiveWorkshopMenu.dashRattle(),
            penalty: 4
        )
    }

    static func pedalPad() -> MotiveFinding {
        MotiveFinding(
            key: "pedalPad",
            title: "Worn pedal pad",
            symptom: "The rubber pad is smooth and moves on the pedal face.",
            system: .cabin,
            repair: MotiveWorkshopMenu.pedalPad(),
            penalty: 3
        )
    }

    static func glovebox() -> MotiveFinding {
        MotiveFinding(
            key: "glovebox",
            title: "Broken glovebox latch",
            symptom: "The glovebox lid pops open during a brisk stop.",
            system: .cabin,
            repair: MotiveWorkshopMenu.glovebox(),
            penalty: 3
        )
    }

    static func windowRunner() -> MotiveFinding {
        MotiveFinding(
            key: "windowRunner",
            title: "Binding window guide",
            symptom: "The side glass rocks and drags midway through its travel.",
            system: .cabin,
            repair: MotiveWorkshopMenu.windowRunner(),
            penalty: 5
        )
    }

    static func seatFoam() -> MotiveFinding {
        MotiveFinding(
            key: "seatFoam",
            title: "Collapsed cushion foam",
            symptom: "The driver's cushion lists to one side with weight on it.",
            system: .cabin,
            repair: MotiveWorkshopMenu.seatFoam(),
            penalty: 5
        )
    }

    static func floorDrain() -> MotiveFinding {
        MotiveFinding(
            key: "floorDrain",
            title: "Blocked cowl drain",
            symptom: "Water pools beneath the air intake after a wash test.",
            system: .cabin,
            repair: MotiveWorkshopMenu.floorDrain(),
            penalty: 5
        )
    }

    static func demister() -> MotiveFinding {
        MotiveFinding(
            key: "demister",
            title: "Disconnected demister duct",
            symptom: "Little air reaches the windshield despite normal blower output.",
            system: .cabin,
            repair: MotiveWorkshopMenu.demister(),
            penalty: 6
        )
    }

    static func consoleLid() -> MotiveFinding {
        MotiveFinding(
            key: "consoleLid",
            title: "Cracked console hinge",
            symptom: "The storage lid twists as it opens.",
            system: .cabin,
            repair: MotiveWorkshopMenu.consoleLid(),
            penalty: 3
        )
    }

    static func doorCheck() -> MotiveFinding {
        MotiveFinding(
            key: "doorCheck",
            title: "Worn door check strap",
            symptom: "The driver's door slips past both of its open positions.",
            system: .cabin,
            repair: MotiveWorkshopMenu.doorCheck(),
            penalty: 4
        )
    }

    static func rearLatch() -> MotiveFinding {
        MotiveFinding(
            key: "rearLatch",
            title: "Sticky rear seat catch",
            symptom: "The folding seat catch does not lock on its first attempt.",
            system: .cabin,
            repair: MotiveWorkshopMenu.rearLatch(),
            penalty: 7
        )
    }

    static func battery() -> MotiveFinding {
        MotiveFinding(
            key: "battery",
            title: "Weak starting battery",
            symptom: "The battery voltage drops sharply under a starter load test.",
            system: .electrics,
            repair: MotiveWorkshopMenu.battery(),
            penalty: 9
        )
    }

    static func alternator() -> MotiveFinding {
        MotiveFinding(
            key: "alternator",
            title: "Low alternator output",
            symptom: "The charging voltage falls when the lights and blower run together.",
            system: .electrics,
            repair: MotiveWorkshopMenu.alternator(),
            penalty: 11
        )
    }

    static func earthStrap() -> MotiveFinding {
        MotiveFinding(
            key: "earthStrap",
            title: "Corroded ground strap",
            symptom: "A voltage drop appears between the engine case and the battery ground.",
            system: .electrics,
            repair: MotiveWorkshopMenu.earthStrap(),
            penalty: 7
        )
    }

    static func starter() -> MotiveFinding {
        MotiveFinding(
            key: "starter",
            title: "Worn starter motor",
            symptom: "The starter draws heavy current and cranks slowly with a known good battery.",
            system: .electrics,
            repair: MotiveWorkshopMenu.starter(),
            penalty: 10
        )
    }

    static func horn() -> MotiveFinding {
        MotiveFinding(
            key: "horn",
            title: "Silent horn",
            symptom: "The horn switch and wiring test correctly but the sounder is silent.",
            system: .electrics,
            repair: MotiveWorkshopMenu.horn(),
            penalty: 4
        )
    }

    static func brakeSwitch() -> MotiveFinding {
        MotiveFinding(
            key: "brakeSwitch",
            title: "Erratic brake light switch",
            symptom: "The brake lights flicker with light pedal pressure.",
            system: .electrics,
            repair: MotiveWorkshopMenu.brakeSwitch(),
            penalty: 6
        )
    }

    static func lampGround() -> MotiveFinding {
        MotiveFinding(
            key: "lampGround",
            title: "Poor tail lamp ground",
            symptom: "The tail lamp dims in time with the turn signal.",
            system: .electrics,
            repair: MotiveWorkshopMenu.lampGround(),
            penalty: 5
        )
    }

    static func washerPump() -> MotiveFinding {
        MotiveFinding(
            key: "washerPump",
            title: "Failed washer pump",
            symptom: "Voltage reaches the pump but no fluid reaches the screen.",
            system: .electrics,
            repair: MotiveWorkshopMenu.washerPump(),
            penalty: 4
        )
    }

    static func wiperPark() -> MotiveFinding {
        MotiveFinding(
            key: "wiperPark",
            title: "Faulty wiper parking contact",
            symptom: "The blades stop in the middle of the windshield.",
            system: .electrics,
            repair: MotiveWorkshopMenu.wiperPark(),
            penalty: 6
        )
    }

    static func hazardRelay() -> MotiveFinding {
        MotiveFinding(
            key: "hazardRelay",
            title: "Intermittent hazard relay",
            symptom: "The hazard lights stop flashing after several cycles.",
            system: .electrics,
            repair: MotiveWorkshopMenu.hazardRelay(),
            penalty: 4
        )
    }

    static func domeSwitch() -> MotiveFinding {
        MotiveFinding(
            key: "domeSwitch",
            title: "Stuck courtesy switch",
            symptom: "The cabin light stays on after the door shuts.",
            system: .electrics,
            repair: MotiveWorkshopMenu.domeSwitch(),
            penalty: 4
        )
    }

    static func rearHeater() -> MotiveFinding {
        MotiveFinding(
            key: "rearHeater",
            title: "Broken rear heater trace",
            symptom: "Two strips in the rear glass stay fogged during a heat test.",
            system: .electrics,
            repair: MotiveWorkshopMenu.rearHeater(),
            penalty: 4
        )
    }

    static func clockFeed() -> MotiveFinding {
        MotiveFinding(
            key: "clockFeed",
            title: "Lost clock memory",
            symptom: "The dashboard clock resets every time the ignition is turned off.",
            system: .electrics,
            repair: MotiveWorkshopMenu.clockFeed(),
            penalty: 3
        )
    }

    static func headlampPlug() -> MotiveFinding {
        MotiveFinding(
            key: "headlampPlug",
            title: "Heat-damaged headlamp socket",
            symptom: "The dipped beam cuts out when the discolored socket is moved.",
            system: .electrics,
            repair: MotiveWorkshopMenu.headlampPlug(),
            penalty: 6
        )
    }

    static func dimmer() -> MotiveFinding {
        MotiveFinding(
            key: "dimmer",
            title: "Erratic instrument dimmer",
            symptom: "The instruments flicker when the brightness control is touched.",
            system: .electrics,
            repair: MotiveWorkshopMenu.dimmer(),
            penalty: 4
        )
    }

    static func fuseBlock() -> MotiveFinding {
        MotiveFinding(
            key: "fuseBlock",
            title: "Oxidized fuse terminal",
            symptom: "An accessory circuit drops out across a corroded fuse contact.",
            system: .electrics,
            repair: MotiveWorkshopMenu.fuseBlock(),
            penalty: 6
        )
    }

    static func ignitionSwitch() -> MotiveFinding {
        MotiveFinding(
            key: "ignitionSwitch",
            title: "Worn ignition contacts",
            symptom: "The accessory feed cuts out when the key is lightly moved.",
            system: .electrics,
            repair: MotiveWorkshopMenu.ignitionSwitch(),
            penalty: 7
        )
    }

    static func antenna() -> MotiveFinding {
        MotiveFinding(
            key: "antenna",
            title: "Poor aerial connection",
            symptom: "Reception is weak and the aerial base shows corrosion.",
            system: .electrics,
            repair: MotiveWorkshopMenu.antenna(),
            penalty: 3
        )
    }

    static func cigarSocket() -> MotiveFinding {
        MotiveFinding(
            key: "cigarSocket",
            title: "Loose accessory socket",
            symptom: "The power socket moves in the dash and intermittently loses its feed.",
            system: .electrics,
            repair: MotiveWorkshopMenu.cigarSocket(),
            penalty: 3
        )
    }

    static func bootLamp() -> MotiveFinding {
        MotiveFinding(
            key: "bootLamp",
            title: "Faulty luggage lamp switch",
            symptom: "The luggage lamp remains on with the lid fully latched.",
            system: .electrics,
            repair: MotiveWorkshopMenu.bootLamp(),
            penalty: 4
        )
    }
}
