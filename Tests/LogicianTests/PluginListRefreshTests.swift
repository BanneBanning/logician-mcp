import XCTest
@testable import Logician

final class PluginListRefreshTests: XCTestCase {
    private let clean = ["ChrVer", "--", "--", "--", "--", "--", "--", "--"]

    func testSelectionBannerIsReplacedByACompleteFreshRead() throws {
        let result = try MCUController.refreshMismatchedInsertCells(
            initial: ["ChrVer", "--", "--", "--", "--", "Horns", "--", "--"],
            axNames: ["ChromaVerb"], refresh: { self.clean }
        )
        XCTAssertEqual(result, clean)
        XCTAssertEqual(MCUController.pluginListAgreesWithAX(mcuCells: result!, axNames: ["ChromaVerb"]), true)
    }

    func testMatchingListDoesNotRefresh() throws {
        let result = try MCUController.refreshMismatchedInsertCells(
            initial: clean, axNames: ["ChromaVerb"], refresh: {
                XCTFail("A matching list must not move the surface again")
                return nil
            }
        )
        XCTAssertEqual(result, clean)
    }

    func testPersistentWrongChainStillFailsIndependentVerification() throws {
        let wrong = ["Limitr", "--", "--", "--", "--", "--", "--", "--"]
        let result = try MCUController.refreshMismatchedInsertCells(
            initial: wrong, axNames: ["ChromaVerb"], refresh: { wrong }
        )
        XCTAssertEqual(MCUController.pluginListAgreesWithAX(mcuCells: result!, axNames: ["ChromaVerb"]), false)
    }

    func testFailedRefreshCannotReuseStaleCells() throws {
        let result = try MCUController.refreshMismatchedInsertCells(
            initial: ["ChrVer", "Horns"], axNames: ["ChromaVerb"], refresh: { nil }
        )
        XCTAssertNil(result)
    }
}
