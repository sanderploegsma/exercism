import XCTest

@testable import BinarySearch

class BinarySearchTests: XCTestCase {
  let runAll = Bool(ProcessInfo.processInfo.environment["RUNALL", default: "false"]) ?? false

  func testFindsAValueInAnArrayWithOneElement() {
    let binarySearch = BinarySearch([6])
    XCTAssertEqual(try! binarySearch.searchFor(6), 0)
  }

  func testFindsAValueInTheMiddleOfAnArray() throws {
    let binarySearch = BinarySearch([1, 3, 4, 6, 8, 9, 11])
    XCTAssertEqual(try! binarySearch.searchFor(6), 3)
  }

  func testFindsAValueAtTheBeginningOfAnArray() throws {
    let binarySearch = BinarySearch([1, 3, 4, 6, 8, 9, 11])
    XCTAssertEqual(try! binarySearch.searchFor(1), 0)
  }

  func testFindsAValueAtTheEndOfAnArray() throws {
    let binarySearch = BinarySearch([1, 3, 4, 6, 8, 9, 11])
    XCTAssertEqual(try! binarySearch.searchFor(11), 6)
  }

  func testFindsAValueInAnArrayOfOddLength() throws {
    let binarySearch = BinarySearch([1, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 634])
    XCTAssertEqual(try! binarySearch.searchFor(144), 9)
  }

  func testFindsAValueInAnArrayOfEvenLength() throws {
    let binarySearch = BinarySearch([1, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377])
    XCTAssertEqual(try! binarySearch.searchFor(21), 5)
  }

  func testIdentifiesThatAValueIsNotIncludedInTheArray() throws {
    let binarySearch = BinarySearch([1, 3, 4, 6, 8, 9, 11])

    XCTAssertThrowsError(try binarySearch.searchFor(7)) { error in
      XCTAssertEqual(error as? BinarySearchError, BinarySearchError.valueNotFound)
    }
  }

  func testAValueSmallerThanTheArraysSmallestValueIsNotFound() throws {
    let binarySearch = BinarySearch([1, 3, 4, 6, 8, 9, 11])

    XCTAssertThrowsError(try binarySearch.searchFor(0)) { error in
      XCTAssertEqual(error as? BinarySearchError, BinarySearchError.valueNotFound)
    }
  }

  func testAValueLargerThanTheArraysLargestValueIsNotFound() throws {
    let binarySearch = BinarySearch([1, 3, 4, 6, 8, 9, 11])

    XCTAssertThrowsError(try binarySearch.searchFor(13)) { error in
      XCTAssertEqual(error as? BinarySearchError, BinarySearchError.valueNotFound)
    }
  }

  func testNothingIsFoundInAnEmptyArray() throws {
    let binarySearch = BinarySearch([])

    XCTAssertThrowsError(try binarySearch.searchFor(1)) { error in
      XCTAssertEqual(error as? BinarySearchError, BinarySearchError.valueNotFound)
    }
  }

  func testNothingIsFoundWhenTheLeftAndRightBoundsCross() throws {
    let binarySearch = BinarySearch([1, 2])

    XCTAssertThrowsError(try binarySearch.searchFor(0)) { error in
      XCTAssertEqual(error as? BinarySearchError, BinarySearchError.valueNotFound)
    }
  }
}
