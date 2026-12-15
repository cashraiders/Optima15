import SwiftUI

@main
struct MotiveLotlineApplication: App {
    @UIApplicationDelegateAdaptor(MotivePushAnchor.self) private var pushAnchor
    @StateObject private var dealer = MotiveDealership()
    @StateObject private var wire = MotiveMarketWire()

    var body: some Scene {
        WindowGroup {
            MotiveIngressGate(loader: MotiveStartingPlate()) {
                MotiveDealershipWindow()
                    .environmentObject(dealer)
                    .environmentObject(wire)
                    .environment(\.locale, Locale(identifier: "en_US"))
                    .preferredColorScheme(.light)
                    .tint(MotiveInk.orange)
            }
        }
    }
}
