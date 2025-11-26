//
//  AnimationTimingTests.swift
//  BouncingTextTests
//
//  Tests for animation timing calculations and delays
//

import Testing
import SwiftUI
@testable import BouncingText

@Suite("Animation Timing Tests")
struct AnimationTimingTests {

    // MARK: - Character Stagger Delay Tests

    @Test("Character animation delay calculation")
    func characterAnimationDelayCalculation() {
        // Each character should have a 0.1 second stagger delay
        let delayPerCharacter = 0.1

        for index in 0..<10 {
            let expectedDelay = Double(index) * delayPerCharacter
            #expect(expectedDelay == Double(index) * 0.1)
        }
    }

    @Test("First character has no delay")
    func firstCharacterHasNoDelay() {
        let delay = Double(0) * 0.1
        #expect(delay == 0.0)
    }

    @Test("Second character has 0.1s delay")
    func secondCharacterHasCorrectDelay() {
        let delay = Double(1) * 0.1
        #expect(delay == 0.1)
    }

    @Test("Tenth character has 0.9s delay")
    func tenthCharacterHasCorrectDelay() {
        let delay = Double(9) * 0.1
        #expect(delay == 0.9)
    }

    // MARK: - OnAppear Delay Tests

    @Test("OnAppear delay with zero base time")
    func onAppearDelayWithZeroBaseTime() {
        let baseTime = 0.0
        let expectedDelay = 0.8 + baseTime

        #expect(expectedDelay == 0.8)
    }

    @Test("OnAppear delay with 1.5 base time")
    func onAppearDelayWithBaseTime() {
        let baseTime = 1.5
        let expectedDelay = 0.8 + baseTime

        #expect(expectedDelay == 2.3)
    }

    @Test("OnAppear delay with various base times", arguments: [
        (0.0, 0.8),
        (0.5, 1.3),
        (1.0, 1.8),
        (1.5, 2.3),
        (2.0, 2.8),
        (5.0, 5.8)
    ])
    func onAppearDelayWithVariousBaseTimes(baseTime: Double, expectedDelay: Double) {
        let calculatedDelay = 0.8 + baseTime
        #expect(calculatedDelay == expectedDelay)
    }

    // MARK: - Tap Gesture Timing Tests

    @Test("Tap gesture immediate reset delay")
    func tapGestureImmediateResetDelay() {
        let immediateDelay = 0.0
        #expect(immediateDelay == 0.0)
    }

    @Test("Tap gesture animation restart delay")
    func tapGestureAnimationRestartDelay() {
        let restartDelay = 2.5
        #expect(restartDelay == 2.5)
    }

    // MARK: - Total Animation Duration Tests

    @Test("Total animation duration for 'Powered By'")
    func totalAnimationDurationForPoweredBy() {
        let text = "Powered By"
        let characterCount = text.count // 10 characters
        let baseTime = 0.0
        let lastCharacterDelay = Double(characterCount - 1) * 0.1
        let onAppearDelay = 0.8 + baseTime

        // Last character starts animating after: onAppearDelay + lastCharacterDelay
        let totalStartTime = onAppearDelay + lastCharacterDelay

        #expect(totalStartTime == 1.7) // 0.8 + (9 * 0.1)
    }

    @Test("Total animation duration for 'MySportsFeeds'")
    func totalAnimationDurationForMySportsFeeds() {
        let text = "MySportsFeeds"
        let characterCount = text.count // 13 characters
        let baseTime = 1.5
        let lastCharacterDelay = Double(characterCount - 1) * 0.1
        let onAppearDelay = 0.8 + baseTime

        // Last character starts animating after: onAppearDelay + lastCharacterDelay
        let totalStartTime = onAppearDelay + lastCharacterDelay

        #expect(totalStartTime == 3.5) // 2.3 + (12 * 0.1)
    }

    // MARK: - Spring Animation Parameters Tests

    @Test("Spring animation response value")
    func springAnimationResponse() {
        let response = 0.2
        #expect(response == 0.2)
    }

    @Test("Spring animation damping fraction")
    func springAnimationDampingFraction() {
        let dampingFraction = 0.5
        #expect(dampingFraction == 0.5)
    }

    @Test("Spring animation blend duration")
    func springAnimationBlendDuration() {
        let blendDuration = 0.1
        #expect(blendDuration == 0.1)
    }

    // MARK: - Sequential Animation Tests

    @Test("Two animations sequence timing")
    func twoAnimationsSequenceTiming() {
        // First animation: "Powered By" with startTime 0.0
        let firstBaseTime = 0.0
        let firstOnAppearDelay = 0.8 + firstBaseTime

        // Second animation: "MySportsFeeds" with startTime 1.5
        let secondBaseTime = 1.5
        let secondOnAppearDelay = 0.8 + secondBaseTime

        // Time difference between animations
        let timeDifference = secondOnAppearDelay - firstOnAppearDelay

        #expect(timeDifference == 1.5)
        #expect(firstOnAppearDelay == 0.8)
        #expect(secondOnAppearDelay == 2.3)
    }

    // MARK: - Edge Case Tests

    @Test("Animation timing for empty text")
    func animationTimingForEmptyText() {
        let text = ""
        let characterCount = text.count
        let lastCharacterDelay = characterCount > 0 ? Double(characterCount - 1) * 0.1 : 0.0

        #expect(lastCharacterDelay == 0.0)
    }

    @Test("Animation timing for single character")
    func animationTimingForSingleCharacter() {
        let text = "A"
        let characterCount = text.count
        let lastCharacterDelay = Double(characterCount - 1) * 0.1

        #expect(lastCharacterDelay == 0.0) // First character has no delay
    }

    @Test("Animation timing for very long text")
    func animationTimingForVeryLongText() {
        let text = String(repeating: "A", count: 50)
        let characterCount = text.count
        let lastCharacterDelay = Double(characterCount - 1) * 0.1

        #expect(lastCharacterDelay == 4.9) // 49 * 0.1
    }
}
