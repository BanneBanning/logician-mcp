import XCTest
@testable import Logician

final class PluginInsertionFormatTests: XCTestCase {
    func testExplicitStereoUsesTheMenuEvenWhenMCUIsAvailable() throws {
        XCTAssertTrue(try PluginInsertionFormat.useMenu(format: "Stereo", allowMouse: true))
    }

    func testExplicitFormatCannotBeSilentlyIgnoredWithoutMousePermission() {
        XCTAssertThrowsError(try PluginInsertionFormat.useMenu(format: "Stereo", allowMouse: false))
    }

    func testUnspecifiedFormatPreservesMCUFirstRouting() throws {
        XCTAssertFalse(try PluginInsertionFormat.useMenu(format: nil, allowMouse: false))
        XCTAssertFalse(try PluginInsertionFormat.useMenu(format: nil, allowMouse: true))
    }

    func testStereoIsSelectedEvenWhenDualMonoAppearsFirst() throws {
        XCTAssertEqual(try PluginInsertionFormat.choice(
            requested: "stereo", available: ["Dual Mono", "Stereo"], required: true
        ), "Stereo")
    }

    func testUnavailableExplicitStereoNeverFallsBackToDualMono() {
        XCTAssertThrowsError(try PluginInsertionFormat.choice(
            requested: "Stereo", available: ["Dual Mono"], required: true
        ))
        XCTAssertThrowsError(try PluginInsertionFormat.choice(
            requested: "Stereo", available: [], required: true
        ))
    }

    func testImplicitMenuFallbackRetainsTheChannelsSupportedFormat() throws {
        XCTAssertEqual(try PluginInsertionFormat.choice(
            requested: "Stereo", available: ["Mono"], required: false
        ), "Mono")
    }
}
