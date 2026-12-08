import XCTest
@testable import ACBLTracker

final class CupGameTests: XCTestCase {
    func testChampionshipIsExcluded() {
        XCTAssertTrue(ESPNClient.isExcludedCupGame(notes: "Emirates NBA Cup - Championship"))
        XCTAssertTrue(ESPNClient.isExcludedCupGame(notes: "Emirates NBA Cup - Final"))
    }

    /// These count toward the league's weekly scoring, so they must not be skipped.
    func testGroupPlayQuarterfinalAndSemifinalCount() {
        XCTAssertFalse(ESPNClient.isExcludedCupGame(notes: "Emirates NBA Cup - Group Play"))
        XCTAssertFalse(ESPNClient.isExcludedCupGame(notes: "Emirates NBA Cup - Quarterfinal"))
        XCTAssertFalse(ESPNClient.isExcludedCupGame(notes: "Emirates NBA Cup - Quarterfinals"))
        XCTAssertFalse(ESPNClient.isExcludedCupGame(notes: "Emirates NBA Cup - Semifinal"))
        XCTAssertFalse(ESPNClient.isExcludedCupGame(notes: "Emirates NBA Cup - Semi-Final"))
    }

    func testNonCupGamesCount() {
        XCTAssertFalse(ESPNClient.isExcludedCupGame(notes: ""))
        XCTAssertFalse(ESPNClient.isExcludedCupGame(notes: "NBA Finals - Game 7"))
    }
}
