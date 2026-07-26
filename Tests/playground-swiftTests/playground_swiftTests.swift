import XCTest
@testable import playground_swift

final class PlaygroundSwiftTests: XCTestCase {
    func testAdd() throws {
        XCTAssertEqual(add(2, 3), 5)
    }
}
