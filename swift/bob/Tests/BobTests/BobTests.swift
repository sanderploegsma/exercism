import XCTest

@testable import Bob

class BobTests: XCTestCase {
  let runAll = Bool(ProcessInfo.processInfo.environment["RUNALL", default: "false"]) ?? false

  func testStatingSomething() {
    XCTAssertEqual("Whatever.", Bob.response("Tom-ay-to, tom-aaaah-to."))
  }

  func testShouting() throws {
    XCTAssertEqual("Whoa, chill out!", Bob.response("WATCH OUT!"))
  }

  func testShoutingGibberish() throws {
    XCTAssertEqual("Whoa, chill out!", Bob.response("FCECDFCAAB"))
  }

  func testAskingAQuestion() throws {
    XCTAssertEqual("Sure.", Bob.response("Does this cryogenic chamber make me look fat?"))
  }

  func testAskingANumericQuestion() throws {
    XCTAssertEqual("Sure.", Bob.response("You are, what, like 15?"))
  }

  func testAskingGibberish() throws {
    XCTAssertEqual("Sure.", Bob.response("fffbbcbeab?"))
  }

  func testTalkingForcefully() throws {
    XCTAssertEqual("Whatever.", Bob.response("Hi there!"))
  }

  func testUsingAcronymsInRegularSpeech() throws {
    XCTAssertEqual("Whatever.", Bob.response("It's OK if you don't want to go work for NASA."))
  }

  func testForcefulQuestion() throws {
    XCTAssertEqual("Calm down, I know what I'm doing!", Bob.response("WHAT'S GOING ON?"))
  }

  func testShoutingNumbers() throws {
    XCTAssertEqual("Whoa, chill out!", Bob.response("1, 2, 3 GO!"))
  }

  func testNoLetters() throws {
    XCTAssertEqual("Whatever.", Bob.response("1, 2, 3"))
  }

  func testQuestionWithNoLetters() throws {
    XCTAssertEqual("Sure.", Bob.response("4?"))
  }

  func testShoutingWithSpecialCharacters() throws {
    XCTAssertEqual(
      "Whoa, chill out!", Bob.response("ZOMG THE %^*@#$(*^ ZOMBIES ARE COMING!!11!!1!"))
  }

  func testShoutingWithNoExclamationMark() throws {
    XCTAssertEqual("Whoa, chill out!", Bob.response("I HATE THE DENTIST"))
  }

  func testStatementContainingQuestionMark() throws {
    XCTAssertEqual("Whatever.", Bob.response("Ending with ? means a question."))
  }

  func testNonLettersWithQuestion() throws {
    XCTAssertEqual("Sure.", Bob.response(":) ?"))
  }

  func testPrattlingOn() throws {
    XCTAssertEqual("Sure.", Bob.response("Wait! Hang on. Are you going to be OK?"))
  }

  func testSilence() throws {
    XCTAssertEqual("Fine. Be that way!", Bob.response(""))
  }

  func testProlongedSilence() throws {
    XCTAssertEqual("Fine. Be that way!", Bob.response("          "))
  }

  func testAlternateSilence() throws {
    XCTAssertEqual("Fine. Be that way!", Bob.response("\t\t\t\t\t\t\t\t\t\t"))
  }

  func testMultipleLineQuestion() throws {
    XCTAssertEqual(
      "Whatever.", Bob.response("\nDoes this cryogenic chamber make me look fat?\nNo."))
  }

  func testStartingWithWhitespace() throws {
    XCTAssertEqual("Whatever.", Bob.response("         hmmmmmmm..."))
  }

  func testEndingWithWhitespace() throws {
    XCTAssertEqual("Sure.", Bob.response("Okay if like my  spacebar  quite a bit?   "))
  }

  func testOtherWhitespace() throws {
    XCTAssertEqual("Fine. Be that way!", Bob.response("\n\r \t"))
  }

  func testNonQuestionEndingWithWhitespace() throws {
    XCTAssertEqual("Whatever.", Bob.response("This is a statement ending with whitespace      "))
  }

}
