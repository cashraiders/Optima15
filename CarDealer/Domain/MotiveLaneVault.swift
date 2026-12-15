import SwiftUI

struct MotiveLaneVault {
    static let shared = MotiveLaneVault()

    @AppStorage("APP_STRUCT_TEXT") var text = ""
}
