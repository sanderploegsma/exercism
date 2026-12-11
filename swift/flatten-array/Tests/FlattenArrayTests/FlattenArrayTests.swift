import XCTest

@testable import FlattenArray

class FlattenArrayTests: XCTestCase {
  let runAll = Bool(ProcessInfo.processInfo.environment["RUNALL", default: "false"]) ?? false

  func testEmpty() {
    let result: [Int] = flattenArray([])
    let expected: [Int] = []
    XCTAssertEqual(expected, result)
  }

  func testNoNesting() throws {
    let result: [Int] = flattenArray([0, 1, 2])
    let expected: [Int] = [0, 1, 2]
    XCTAssertEqual(expected, result)
  }

  func testFlattensANestedArray() throws {
    let result: [Int] = flattenArray([[[]]])
    let expected: [Int] = []
    XCTAssertEqual(expected, result)
  }

  func testFlattensArrayWithJustIntegersPresent() throws {
    let result: [Int] = flattenArray([1, [2, 3, 4, 5, 6, 7], 8])
    let expected: [Int] = [1, 2, 3, 4, 5, 6, 7, 8]
    XCTAssertEqual(expected, result)
  }

  func test5LevelNesting() throws {
    let result: [Int] = flattenArray([0, 2, [[2, 3], 8, 100, 4, [[[50]]]], -2])
    let expected: [Int] = [0, 2, 2, 3, 8, 100, 4, 50, -2]
    XCTAssertEqual(expected, result)
  }

  func test6LevelNesting() throws {
    let result: [Int] = flattenArray([1, [2, [[3]], [4, [[5]]], 6, 7], 8])
    let expected: [Int] = [1, 2, 3, 4, 5, 6, 7, 8]
    XCTAssertEqual(expected, result)
  }

  func testNullValuesAreOmittedFromTheFinalResult() throws {
    let result: [Int] = flattenArray([1, 2, nil])
    let expected: [Int] = [1, 2]
    XCTAssertEqual(expected, result)
  }

  func testConsecutiveNullValuesAtTheFrontOfTheListAreOmittedFromTheFinalResult() throws {
    let result: [Int] = flattenArray([nil, nil, 3])
    let expected: [Int] = [3]
    XCTAssertEqual(expected, result)
  }

  func testConsecutiveNullValuesInTheMiddleOfTheListAreOmittedFromTheFinalResult() throws {
    let result: [Int] = flattenArray([1, nil, nil, 4])
    let expected: [Int] = [1, 4]
    XCTAssertEqual(expected, result)
  }

  func test6LevelNestListWithNullValues() throws {
    let result: [Int] = flattenArray([0, 2, [[2, 3], 8, [[100]], nil, [[nil]]], -2])
    let expected: [Int] = [0, 2, 2, 3, 8, 100, -2]
    XCTAssertEqual(expected, result)
  }

  func testAllValuesInNestedListAreNull() throws {
    let result: [Int] = flattenArray([nil, [[[nil]]], nil, nil, [[nil, nil], nil], nil])
    let expected: [Int] = []
    XCTAssertEqual(expected, result)
  }
}
