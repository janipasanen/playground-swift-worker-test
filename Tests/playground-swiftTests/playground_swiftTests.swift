import XCTest
@testable import playground_swift

final class PlaygroundTests: XCTestCase {
    func testAdd() {
        XCTAssertEqual(add(2, 3), 5)
    }
}
