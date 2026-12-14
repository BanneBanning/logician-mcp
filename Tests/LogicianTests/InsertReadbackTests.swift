import XCTest
@testable import Logician

final class InsertReadbackTests: XCTestCase {
    func testGroupedAndInterleavedSends() {
        let a = StripChild(role: "AXGroup", description: "Bus 5")
        let b = StripChild(role: "AXGroup", description: "B 12")
        let x = StripChild(role: "AXSlider", description: "send knob", valueDescription: "-10.5")
        let y = StripChild(role: "AXSlider", description: "send knob", value: "-10.6")
        let plugin = StripChild(role: "AXGroup", description: "Tape")
        for layout in [[a, b, x, y], [a, x, b, y]] {
            let result = ChannelStrip.read(children: [plugin] + layout + [plugin])
            XCTAssertEqual(result.plugins, ["Tape", "Tape"])
            XCTAssertEqual(result.sends, [
                ChannelStrip.Send(destination: "Bus 5", level: "-10.5"),
                ChannelStrip.Send(destination: "B 12", level: "-10.6")
            ])
        }
        XCTAssertTrue(ChannelStrip.read(children: [plugin, x, y]).sends.isEmpty)
    }

    func testUnavailableInsertRequiresCorroboration() {
        let names = ["soothe2", "Tape", "Lindell 80", "Inf EQ", "TH-U Slate", "UAD Friedma"]
        let flags = [false, false, false, false, false, true]
        let cells = ["*--", "TH-USl", "Inf EQ", "Lind80", "Tape", "sooth2", "--", "--"]
        func check(_ row: [String], _ bypass: [Bool]) -> Bool {
            MCUController.confirmsBypassedPlaceholder(cells: row, names: names, bypassed: bypass)
        }
        XCTAssertTrue(check(cells, flags))
        XCTAssertFalse(check(cells, Array(flags.reversed())))
        XCTAssertFalse(check(cells, Array(repeating: false, count: 6)))
        for bad in ["Guitar", "--", "*--", "Gain"] {
            var row = cells
            row[5] = bad
            XCTAssertFalse(check(row, flags))
        }
        XCTAssertFalse(MCUController.confirmsBypassedPlaceholder(
            cells: ["*--"], names: ["Gain"], bypassed: [true]
        ))
    }
}
