//
//  BounceAnimationViewTests.swift
//  BouncingTextTests
//
//  Unit tests for BounceAnimationView component
//

import Testing
import SwiftUI
@testable import BouncingText

@Suite("BounceAnimationView Tests")
struct BounceAnimationViewTests {

    // MARK: - Initialization Tests

    @Test("Initialize with simple text")
    func initializeWithSimpleText() {
        let view = BounceAnimationView(text: "Hello", startTime: 0.0)

        #expect(view.characters.count == 5)
        #expect(view.characters == ["H", "e", "l", "l", "o"])
        #expect(view.baseTime == 0.0)
    }

    @Test("Initialize with empty string")
    func initializeWithEmptyString() {
        let view = BounceAnimationView(text: "", startTime: 0.0)

        #expect(view.characters.isEmpty)
        #expect(view.baseTime == 0.0)
    }

    @Test("Initialize with single character")
    func initializeWithSingleCharacter() {
        let view = BounceAnimationView(text: "A", startTime: 1.5)

        #expect(view.characters.count == 1)
        #expect(view.characters == ["A"])
        #expect(view.baseTime == 1.5)
    }

    @Test("Initialize with multi-word text")
    func initializeWithMultiWordText() {
        let view = BounceAnimationView(text: "Hello World", startTime: 0.0)

        #expect(view.characters.count == 11)
        #expect(view.characters.contains(" "))
        #expect(view.characters[5] == " ")
    }

    @Test("Initialize with special characters")
    func initializeWithSpecialCharacters() {
        let view = BounceAnimationView(text: "Hello!", startTime: 0.0)

        #expect(view.characters.count == 6)
        #expect(view.characters.last == "!")
    }

    @Test("Initialize with numbers")
    func initializeWithNumbers() {
        let view = BounceAnimationView(text: "Test123", startTime: 0.0)

        #expect(view.characters.count == 7)
        #expect(view.characters.contains("1"))
        #expect(view.characters.contains("2"))
        #expect(view.characters.contains("3"))
    }

    @Test("Initialize with emoji")
    func initializeWithEmoji() {
        let view = BounceAnimationView(text: "Hi👋", startTime: 0.0)

        #expect(view.characters.count == 3)
        #expect(view.characters.last == "👋")
    }

    // MARK: - Base Time Tests

    @Test("Initialize with zero start time")
    func initializeWithZeroStartTime() {
        let view = BounceAnimationView(text: "Test", startTime: 0.0)

        #expect(view.baseTime == 0.0)
    }

    @Test("Initialize with positive start time")
    func initializeWithPositiveStartTime() {
        let view = BounceAnimationView(text: "Test", startTime: 1.5)

        #expect(view.baseTime == 1.5)
    }

    @Test("Initialize with large start time")
    func initializeWithLargeStartTime() {
        let view = BounceAnimationView(text: "Test", startTime: 10.5)

        #expect(view.baseTime == 10.5)
    }

    // MARK: - Character Array Tests

    @Test("Characters preserve order")
    func charactersPreserveOrder() {
        let text = "SwiftUI"
        let view = BounceAnimationView(text: text, startTime: 0.0)

        for (index, char) in view.characters.enumerated() {
            let expectedChar = Array(text)[index]
            #expect(char == expectedChar)
        }
    }

    @Test("Characters are unique instances")
    func charactersAreUniqueInstances() {
        let view = BounceAnimationView(text: "aaa", startTime: 0.0)

        #expect(view.characters.count == 3)
        #expect(view.characters.allSatisfy { $0 == "a" })
    }

    // MARK: - Real-world Text Tests

    @Test("Initialize with 'Powered By' text")
    func initializeWithPoweredByText() {
        let view = BounceAnimationView(text: "Powered By", startTime: 0.0)

        #expect(view.characters.count == 10)
        #expect(view.baseTime == 0.0)
        #expect(String(view.characters) == "Powered By")
    }

    @Test("Initialize with 'MySportsFeeds' text")
    func initializeWithMySportsFeedsText() {
        let view = BounceAnimationView(text: "MySportsFeeds", startTime: 1.5)

        #expect(view.characters.count == 13)
        #expect(view.baseTime == 1.5)
        #expect(String(view.characters) == "MySportsFeeds")
    }
}
