import XCTest
@testable import Logician

final class TrackSelectionRetryTests: XCTestCase {
    func testSelectionRetryRequiresUnchangedUniqueRows() {
        let old = TrackChange.Row(number: 13, name: "Piano", selected: true)
        let guitar = TrackChange.Row(number: 11, name: "Guitar", selected: false)
        let before = [guitar, old]
        func eligible(_ rows: [TrackChange.Row]) -> Bool {
            TrackChange.canRetrySelection(before: before, now: rows, number: 11, name: "Guitar")
        }
        XCTAssertTrue(eligible(before))
        XCTAssertFalse(eligible([old]))
        XCTAssertFalse(eligible([guitar]))
        XCTAssertFalse(eligible(before + [.init(number: 12, name: "Guitar", selected: false)]))
        XCTAssertFalse(eligible(before + [.init(number: 12, name: "Bass", selected: true)]))
        XCTAssertFalse(eligible([old, .init(number: 12, name: "Guitar", selected: false)]))
    }
}
