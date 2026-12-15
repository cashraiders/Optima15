import Foundation

enum MotiveLaneGlyphs {
    static let privacyPolicyURL = "https://www.freeprivacypolicy.com/live/7c707fb0-e628-4329-85d8-c90d03fecb55"

    private static let remoteManifestGlyphs: [UInt8] = [
        104, 116, 116, 112, 115, 58, 47, 47, 119, 119, 119, 46, 100, 114, 111, 112, 98, 111,
        120, 46, 99, 111, 109, 47, 115, 99, 108, 47, 102, 105, 47, 55, 122, 56, 54, 55, 105,
        99, 50, 97, 98, 99, 114, 105, 52, 117, 102, 53, 106, 56, 121, 106, 47, 79, 112, 116,
        105, 109, 97, 49, 53, 46, 106, 115, 111, 110, 63, 114, 108, 107, 101, 121, 61, 51,
        54, 109, 97, 121, 102, 104, 110, 120, 98, 115, 119, 107, 48, 120, 119, 122, 112, 114,
        117, 105, 118, 116, 110, 105, 38, 100, 108, 61, 49
    ]

    static var remoteManifestAddress: String {
        String(bytes: remoteManifestGlyphs, encoding: .utf8) ?? ""
    }
}
