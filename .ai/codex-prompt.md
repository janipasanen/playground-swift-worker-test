<system_instructions>
You are an expert Swift and Vapor developer. Your goal is to resolve the GitHub issue described below.
You must provide a working implementation that passes all required tests.
Respond only with the necessary code changes and the verification test command.
</system_instructions>

<issue>
  <number>1</number>
  <title>Fix bug in add function</title>
  <body>
The add function currently subtracts instead of adding. Please fix it. The test testAdd should pass.
  </body>
  <comments>
    <comment index="1">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="2">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="3">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="4">✅ Arbetsbranch skapad: `ai/issue-1`. Förbereder Codex...</comment>
    <comment index="5">🤖 Startar Codex för första implementeringsförsöket...</comment>
    <comment index="6">🚫 AI blockerades.

**Orsak:** **Category:** Codex Error
**Details:** Codex error: Codex failed for issue #1: Retry exhausted: All 3 attempts failed. Last error: Command error: Command 'ollama' failed with exit code 1: Error: unknown flag: --prompt-file</comment>
    <comment index="7">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="8">✅ Arbetsbranch skapad: `ai/issue-1`. Förbereder Codex...</comment>
    <comment index="9">🤖 Startar Codex för första implementeringsförsöket...</comment>
    <comment index="10">✅ Implementering färdig. Verifierar bygge och tester...</comment>
    <comment index="11">🤖 Iteration 2/3: Försöker åtgärda fel baserat på tidigare historik...</comment>
    <comment index="12">✅ Implementering färdig. Verifierar bygge och tester...</comment>
    <comment index="13">🤖 Iteration 3/3: Försöker åtgärda fel baserat på tidigare historik...</comment>
    <comment index="14">✅ Implementering färdig. Verifierar bygge och tester...</comment>
    <comment index="15">🚫 AI blockerades.

**Orsak:** Max iterationer nådda. Senaste felet: Codex lämnade ingen testkommando-fil (.ai/test-command.txt saknas).</comment>
    <comment index="16">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="17">✅ Arbetsbranch skapad: `ai/issue-1`. Förbereder Codex...</comment>
    <comment index="18">🤖 Startar Codex för första implementeringsförsöket...</comment>
    <comment index="19">✅ Implementering färdig. Verifierar bygge och tester...</comment>
    <comment index="20">✅ Kod committad och pushad. Slutför nu Pull Request...</comment>
    <comment index="21">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="22">✅ Arbetsbranch skapad: `ai/issue-1`. Förbereder Codex...</comment>
    <comment index="23">🤖 AI började arbeta. Analyserar kontext...</comment>
    <comment index="24">🤖 Startar Codex för första implementeringsförsöket...</comment>
    <comment index="25">✅ Arbetsbranch skapad: `ai/issue-1`. Förbereder Codex...</comment>
  </comments>
</issue>

<project_context>
  <base_branch>main</base_branch>
  <working_branch>ai/issue-1</working_branch>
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
1. Plan: Describe your implementation strategy in .ai/plan.md before making changes.
2. Implementation: Provide the code changes.
3. Summary: Write a concise 'Summary of Changes' (what was fixed and why) to `.ai/pr-summary.txt`.
4. Verification: Write the exact test command(s) to `.ai/test-command.txt` (one per line).
5. Additional Iterations: If you need more attempts, add `# REQUEST_MORE_ITERATIONS` to `.ai/test-command.txt`.
</final_instructions>
