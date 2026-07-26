<system_instructions>
You are an expert Swift and Vapor developer. Your goal is to resolve the GitHub issue described below.
You must provide a working implementation that passes all required tests.
Respond only with the necessary code changes and the verification test command.
</system_instructions>

<issue>
  <number>8</number>
  <title>Code Smell: Debug print in /tmp/.tmpQqX4KY/main.swift</title>
  <body>
Found a debug print statement at /tmp/.tmpQqX4KY/main.swift:1

`print("AI-AUDIT-TEST")`

These should be removed or replaced with a proper logging system.
  </body>
  <comments>
    <comment index="1">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="2">✅ Arbetsbranch skapad: `ai/issue-8`. Förbereder Codex...</comment>
    <comment index="3">🤖 Startar Codex för första implementeringsförsöket...</comment>
    <comment index="4">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="5">✅ Arbetsbranch skapad: `ai/issue-8`. Förbereder Codex...</comment>
  </comments>
</issue>

<project_context>
  <base_branch>main</base_branch>
  <working_branch>ai/issue-8</working_branch>
  <metadata>
Project Name: playground-swift
Swift Version: 6.0
Products: // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "playground-swift",
            targets: ["playground-swift"]),
Dependencies: "playground-swift"
Targets: "playground-swift"

  </metadata>
  <source_tree>
playground-swift/
  playground_swift.swift (64 bytes)

Tests/
  playground-swiftTests/
    playground_swiftTests.swift (169 bytes)
  </source_tree>
  <documentation>
    <package_swift>
// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "playground-swift",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "playground-swift",
            targets: ["playground-swift"]),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "playground-swift"),
        .testTarget(
            name: "playground-swiftTests",
            dependencies: ["playground-swift"]
        ),
    ]
)

    </package_swift>
  </documentation>
</project_context>

<rules>
  <rule>Make the smallest possible change to resolve the issue.</rule>
  <rule>Follow the project's existing code style.</rule>
  <rule>Do not create unnecessary refactoring.</rule>
  <rule>Do not modify unrelated code.</rule>
  <rule>Do not commit, push, or run any git commands.</rule>
  <rule>Do not run swift test without a filter.</rule>
  <rule>Write a test for your change (or select an existing test).</rule>
  <rule>Write the exact test command to the file .ai/test-command.txt. The command MUST start with a safe prefix. Create the .ai/ directory first if it does not exist.</rule>
  <rule>Leave the work on disk. The Rust orchestrator will handle git.</rule>
</rules>

<final_instructions>
You MUST create the following files using your tool calls. The worker will consider your attempt a failure if any of these are missing from the filesystem:
1. .ai/plan.md: Describe your implementation strategy here. MUST be updated in every iteration.
2. Code Changes: Apply the necessary fixes to the source files.
3. .ai/pr-summary.txt: Write a concise 'Summary of Changes' (what was fixed and why).
4. .ai/test-command.txt: Write the exact test command(s) to run for verification (one per line). This file is MANDATORY. Even if you are just planning, write the command you INTEND to use.
5. Iteration Control: If you believe the issue requires more iterations to solve, append `# REQUEST_MORE_ITERATIONS` as a separate line in `.ai/test-command.txt`.
</final_instructions>
