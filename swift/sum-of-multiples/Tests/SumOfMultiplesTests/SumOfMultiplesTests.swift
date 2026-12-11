import XCTest

@testable import SumOfMultiples

class SumOfMultiplesTests: XCTestCase {
  let runAll = Bool(ProcessInfo.processInfo.environment["RUNALL", default: "false"]) ?? false

  func testNoMultiplesWithinLimit() {
    XCTAssertEqual(toLimit(1, inMultiples: [3, 5]), 0)
  }

  func testOneFactorHasMultiplesWithinLimit() throws {
    XCTAssertEqual(toLimit(4, inMultiples: [3, 5]), 3)
  }

  func testMoreThanOneMultipleWithinLimit() throws {
    XCTAssertEqual(toLimit(7, inMultiples: [3]), 9)
  }

  func testMoreThanOneFactorWithMultiplesWithinLimit() throws {
    XCTAssertEqual(toLimit(10, inMultiples: [3, 5]), 23)
  }

  func testEachMultipleIsOnlyCountedOnce() throws {
    XCTAssertEqual(toLimit(100, inMultiples: [3, 5]), 2318)
  }

  func testAMuchLargerLimit() throws {
    XCTAssertEqual(toLimit(1000, inMultiples: [3, 5]), 233168)
  }

  func testThreeFactors() throws {
    XCTAssertEqual(toLimit(20, inMultiples: [7, 13, 17]), 51)
  }

  func testFactorsNotRelativelyPrime() throws {
    XCTAssertEqual(toLimit(15, inMultiples: [4, 6]), 30)
  }

  func testSomePairsOfFactorsRelativelyPrimeAndSomeNot() throws {
    XCTAssertEqual(toLimit(150, inMultiples: [5, 6, 8]), 4419)
  }

  func testOneFactorIsAMultipleOfAnother() throws {
    XCTAssertEqual(toLimit(51, inMultiples: [5, 25]), 275)
  }

  func testMuchLargerFactors() throws {
    XCTAssertEqual(toLimit(10000, inMultiples: [43, 47]), 2_203_160)
  }

  func testAllNumbersAreMultiplesOf1() throws {
    XCTAssertEqual(toLimit(100, inMultiples: [1]), 4950)
  }

  func testNoFactorsMeansAnEmptySum() throws {
    XCTAssertEqual(toLimit(10000, inMultiples: []), 0)
  }

  func testTheOnlyMultipleOf0Is0() throws {
    XCTAssertEqual(toLimit(1, inMultiples: [0]), 0)
  }

  func testTheFactor0DoesNotAffectTheSumOfMultiplesOfOtherFactors() throws {
    XCTAssertEqual(toLimit(4, inMultiples: [3, 0]), 3)
  }

  func testSolutionsUsingIncludeExcludeMustExtendToCardinalityGreaterThan3() throws {
    XCTAssertEqual(toLimit(10000, inMultiples: [2, 3, 5, 7, 11]), 39_614_537)
  }
}
