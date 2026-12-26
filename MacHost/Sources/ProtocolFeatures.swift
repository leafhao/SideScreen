import Foundation

// One unknown byte is ignored by a stock 1.3.0 host. Never send a reply
// to a stock Android client, which disconnects on unknown server messages.
enum ProtocolFeatures {
    static let hello: UInt8 = 240
    static let keyboard: UInt8 = 2
    static let gestures: UInt8 = 4
    static let pen: UInt8 = 8
    static func reply(_ features: UInt8) -> Data { Data([241, features & 14]) }
}
