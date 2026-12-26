import XCTest
import Network
@testable import SideScreen

final class SharedDesktopTests: XCTestCase {
    func testTabletModeSelection() {
        let target = DesktopSize(width: 1524, height: 1016)
        XCTAssertEqual(DesktopSize(width: 3048, height: 2032).tabletTarget, target)
        let sizes = [(1920,1080), (960,540), (1312,848), (1440,900)].map(DesktopSize.init)
        XCTAssertEqual(sizes.compactMap { s in s.score(for: target).map { (s, $0) } }
            .min { $0.1 < $1.1 }?.0, DesktopSize(width: 1312, height: 848))
        XCTAssertNil(sizes.first?.score(for: target))
        XCTAssertEqual(target.score(for: target), 0)
    }

    func testRealLoopbackInputAndDisconnect() async throws {
        let server = StreamingServer(port: 0)
        server.inputFeatures = 14
        defer { server.stop() }
        let key = expectation(description: "key")
        let pen = expectation(description: "pen")
        let swipe = expectation(description: "swipe")
        let closed = expectation(description: "disconnect")
        let reply = expectation(description: "reply")
        server.onKeyEvent = { action, code in
            XCTAssertEqual(action, 0)
            XCTAssertEqual(code, 55)
            key.fulfill()
        }
        server.onGesture = { kind, direction in
            XCTAssertEqual(kind, 1)
            XCTAssertEqual(direction, 2)
            swipe.fulfill()
        }
        server.onPenEvent = { _, _, x, y, pressure in
            XCTAssertEqual(x, 0.5)
            XCTAssertEqual(y, 0.5)
            XCTAssertEqual(pressure, 0.5)
            pen.fulfill()
        }
        server.onClientDisconnected = { closed.fulfill() }
        try await server.start()
        let client = NWConnection(host: "127.0.0.1", port: NWEndpoint.Port(rawValue: try XCTUnwrap(server.boundPort))!, using: .tcp)
        client.start(queue: .global())
        client.send(content: Data([239, 128, 139, 142, 136, 128, 135, 143, 128, 240, 12, 8, 242, 0]), completion: .idempotent)
        client.receive(minimumIncompleteLength: 2, maximumLength: 2) { data, _, _, _ in
            XCTAssertEqual(data, Data([241, 14]))
            reply.fulfill()
        }
        await fulfillment(of: [reply], timeout: 3)
        XCTAssertEqual(server.tabletPanel, DesktopSize(width: 3048, height: 2032))
        var bytes = Data([0, 55, 243, 1, 0, 0, 0, 2, 244, 1, 0])
        for _ in 0..<3 { bytes.append(contentsOf: [0, 0, 0, 63]) }
        client.send(content: bytes, completion: .idempotent)
        await fulfillment(of: [key, swipe, pen], timeout: 3)
        client.cancel()
        await fulfillment(of: [closed], timeout: 3)
    }
}
