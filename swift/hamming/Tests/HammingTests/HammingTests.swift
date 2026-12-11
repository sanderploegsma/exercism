import XCTest

@testable import Hamming

class HammingTests: XCTestCase {
  let runAll = Bool(ProcessInfo.processInfo.environment["RUNALL", default: "false"]) ?? false

  func testEmptyStrands() {
    let result = try! Hamming.compute("", against: "")!
    let expected = 0
    XCTAssertEqual(expected, result)
  }

  func testSingleLetterIdenticalStrands() throws {
    let result = try! Hamming.compute("A", against: "A")!
    let expected = 0
    XCTAssertEqual(expected, result)
  }

  func testSingleLetterDifferentStrands() throws {
    let result = try! Hamming.compute("G", against: "T")!
    let expected = 1
    XCTAssertEqual(expected, result)
  }

  func testLongIdenticalStrands() throws {
    let result = try! Hamming.compute("GGACTGAAATCTG", against: "GGACTGAAATCTG")!
    let expected = 0
    XCTAssertEqual(expected, result)
  }

  func testLongDifferentStrands() throws {
    let result = try! Hamming.compute("GGACGGATTCTG", against: "AGGACGGATTCT")!
    let expected = 9
    XCTAssertEqual(expected, result)
  }

  func testDisallowFirstStrandLonger() throws {
    XCTAssertThrowsError(try Hamming.compute("AATG", against: "AAA"))
  }

  func testDisallowSecondStrandLonger() throws {
    XCTAssertThrowsError(try Hamming.compute("ATA", against: "AGTG"))
  }

  func testDisallowEmptyFirstStrand() throws {
    XCTAssertThrowsError(try Hamming.compute("", against: "G"))
  }

  func testDisallowEmptySecondStrand() throws {
    XCTAssertThrowsError(try Hamming.compute("G", against: ""))
  }
}
