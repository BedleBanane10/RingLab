import XCTest
@testable import PulseLoop

@MainActor
final class RingLabTests: XCTestCase {
    func testGestureCommandsAreFixedLengthAndResettable() {
        let camera = RingLabGestureProtocol.commands(from: .off, to: .camera)
        XCTAssertEqual(camera.last.map { Array($0.prefix(2)) }, [0x07, 0x01])
        let hid = RingLabGestureProtocol.commands(from: .camera, to: .hid2)
        XCTAssertEqual(hid.last.map { Array($0.prefix(6)) }, [0x52, 0, 0, 0, 0, 2])
        let reset = RingLabGestureProtocol.commands(from: .off, to: .off)
        XCTAssertEqual(reset.last.map { Array($0.prefix(9)) }, [0x52, 0, 0, 0, 0, 255, 255, 255, 255])
        XCTAssertTrue((camera + hid + reset).allSatisfy { $0.count == 20 })
    }

    func testShakeRecognitionRejectsOtherAndTruncatedFrames() {
        let shake = Data([0x06, 0x02] + [UInt8](repeating: 0, count: 18))
        XCTAssertTrue(RingLabGestureProtocol.isShake(shake))
        XCTAssertFalse(RingLabGestureProtocol.isShake(Data([0x06, 0x02])))
        XCTAssertFalse(RingLabGestureProtocol.isShake(Data([0x06, 0x01] + [UInt8](repeating: 0, count: 18))))
    }

    func testCoverageIgnoresDuplicateAndUnsortedTimestamps() {
        let start = Date(timeIntervalSince1970: 1_000_000)
        let dates = [0, 5, 5, 70].map { start.addingTimeInterval(Double($0 * 60)) }
        let summary = RingLabCoverage.summary(dates: Array(dates.reversed()), cadenceMinutes: 5)
        XCTAssertEqual(summary.count, 3)
        XCTAssertEqual(summary.gaps, 1)
        XCTAssertEqual(summary.longest, 65 * 60)
    }
}
