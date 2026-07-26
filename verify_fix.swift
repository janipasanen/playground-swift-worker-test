import Foundation

let filePath = "main.swift"
do {
    if FileManager.default.fileExists(atPath: filePath) {
        let content = try String(contentsOfFile: filePath, encoding: .utf8)
        if content.contains("AI-AUDIT-TEST") {
            print("Error: Debug print statement found in main.swift")
            exit(1)
        }
    }
    print("Success: Debug print statement not found.")
    exit(0)
} catch {
    print("Error reading file: \(error)")
    exit(1)
}
