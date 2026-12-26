import XCTest
@testable import SideScreen

final class ProtocolFeaturesTests: XCTestCase {
    func testNegotiation() {
        XCTAssertEqual(ProtocolFeatures.hello, 240)
        XCTAssertEqual(Array(ProtocolFeatures.reply(255)), [241, 14])
        XCTAssertEqual(Array(ProtocolFeatures.reply(0)), [241, 0])
    }
}
