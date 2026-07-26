<system_instructions>
You are an expert Swift and Vapor developer. Your goal is to resolve the GitHub issue described below.
You must provide a working implementation that passes all required tests.
Respond only with the necessary code changes and the verification test command.
</system_instructions>

<issue>
  <number>93</number>
  <title>Code Smell in main.swift</title>
  <body>
Debug print statement found. at main.swift:1

`print("AI-AUDIT-TEST")`

Please review this and consider refactoring.
  </body>
  <comments>
    <comment index="1">🤖 AI började arbeta. Analyserar kontext...</comment>
  </comments>
</issue>

<project_context>
  <base_branch>main</base_branch>
  <working_branch>ai/issue-93</working_branch>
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
    playground_swiftTests.swift (157 bytes)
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

<iteration_history>
  <attempt index='1'>
    <plan>
# Plan for Issue 93: Code Smell in main.swift

## Goal
Remove the debug print statement `print("AI-AUDIT-TEST")` from `main.swift`.

## Steps
1. Remove the line `print("AI-AUDIT-TEST")` from `main.swift`.
2. Verify the file is empty or the line is gone.
3. Create a PR summary.
4. Specify the test command.

    </plan>
    <failure_type>Prompt/Command Error</failure_type>
    <changes_diff>
diff --git a/main.swift b/main.swift
index 7e76e40..e69de29 100644
--- a/main.swift
+++ b/main.swift
@@ -1 +0,0 @@
-print("AI-AUDIT-TEST")
    </changes_diff>
    <failure_reason>
Ogiltigt testkommando: Test error: Test command must start with one of the safe prefixes: ["swift", "make", "./scripts/test"], got: 'sh -c "grep -q "AI-AUDIT-TEST" main.swift && exit 1 || exit 0"'
Kommando: `sh -c "grep -q "AI-AUDIT-TEST" main.swift && exit 1 || exit 0"`
    </failure_reason>
  </attempt>
  <attempt index='2'>
    <plan>
# Plan for Issue 93: Code Smell in main.swift

## Goal
Remove the debug print statement `print("AI-AUDIT-TEST")` from `main.swift`.

## Steps
1. Verify the debug print statement is removed from `main.swift`.
2. Create a PR summary describing the fix.
3. Provide a verification command using `swift` to ensure the print statement is gone.

    </plan>
    <failure_type>Prompt/Command Error</failure_type>
    <changes_diff>
diff --git a/main.swift b/main.swift
index 7e76e40..e69de29 100644
--- a/main.swift
+++ b/main.swift
@@ -1 +0,0 @@
-print("AI-AUDIT-TEST")
    </changes_diff>
    <failure_reason>
Ogiltigt testkommando: Test error: Test command contains forbidden shell character ';'. Only single commands are allowed.
Kommando: `swift -e 'import Foundation; try? String(contentsOfFile: "main.swift").contains("AI-AUDIT-TEST") == true ? exit(1) : exit(0)'`
    </failure_reason>
  </attempt>
</iteration_history>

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
  <rule>Your previous two attempts produced semantically similar changes but still failed. You are likely stuck in a local minimum.
Try these recovery strategies:
1. Detailed Logging: Add print statements or logs to inspect the internal state of the variables at the point of failure.
2. Simplification: Temporarily simplify the implementation to a minimal working version, then incrementally add complexity.
3. Boundary Analysis: Re-examine the edge cases of the failing tests.
4. Fresh Perspective: Abandon the current logic and try a completely different approach to solve the problem.</rule>
</rules>

<final_instructions>
You MUST create the following files using your tool calls. The worker will consider your attempt a failure if any of these are missing from the filesystem:
1. .ai/plan.md: Describe your implementation strategy here. MUST be updated in every iteration.
2. Code Changes: Apply the necessary fixes to the source files.
3. .ai/pr-summary.txt: Write a concise 'Summary of Changes' (what was fixed and why).
4. .ai/test-command.txt: Write the exact test command(s) to run for verification (one per line). This file is MANDATORY. Even if you are just planning, write the command you INTEND to use.
5. Iteration Control: If you believe the issue requires more iterations to solve, append `# REQUEST_MORE_ITERATIONS` as a separate line in `.ai/test-command.txt`.
</final_instructions>
