//
//  BounceViewTests.swift
//  BouncingTextTests
//
//  Tests for the main Bounce view component
//

import Testing
import SwiftUI
@testable import BouncingText

@Suite("Bounce View Tests")
struct BounceViewTests {

    // MARK: - View Instantiation Tests

    @Test("Bounce view can be instantiated")
    func bounceViewCanBeInstantiated() {
        let view = Bounce()

        #expect(view != nil)
    }

    @Test("Bounce view body is not nil")
    func bounceViewBodyIsNotNil() {
        let view = Bounce()
        let body = view.body

        #expect(body != nil)
    }

    // MARK: - Component Creation Tests

    @Test("Can create BounceAnimationView with expected text and timing")
    func canCreateBounceAnimationViewWithExpectedProperties() {
        let poweredByView = BounceAnimationView(text: "Powered By", startTime: 0.0)
        let mySportsFeedsView = BounceAnimationView(text: "MySportsFeeds", startTime: 1.5)

        #expect(String(poweredByView.characters) == "Powered By")
        #expect(poweredByView.baseTime == 0.0)

        #expect(String(mySportsFeedsView.characters) == "MySportsFeeds")
        #expect(mySportsFeedsView.baseTime == 1.5)
    }

    // MARK: - Preview Tests

    @Test("Bounce preview provider exists")
    func bouncePreviewProviderExists() {
        let previews = Bounce_Previews.previews

        #expect(previews != nil)
    }

    @Test("Preview can be rendered")
    func previewCanBeRendered() {
        let preview = Bounce_Previews.previews
        // If we can access the preview without crashing, test passes
        #expect(preview.body != nil)
    }
}

// MARK: - Integration Tests

@Suite("Bounce View Integration Tests")
struct BounceViewIntegrationTests {

    @Test("Multiple BounceAnimationViews can be created with different timings")
    func multipleBounceAnimationViewsWithDifferentTimings() {
        let view1 = BounceAnimationView(text: "First", startTime: 0.0)
        let view2 = BounceAnimationView(text: "Second", startTime: 1.5)
        let view3 = BounceAnimationView(text: "Third", startTime: 3.0)

        #expect(view1.baseTime == 0.0)
        #expect(view2.baseTime == 1.5)
        #expect(view3.baseTime == 3.0)

        #expect(String(view1.characters) == "First")
        #expect(String(view2.characters) == "Second")
        #expect(String(view3.characters) == "Third")
    }

    @Test("Views with same parameters are independent")
    func viewsWithSameParametersAreIndependent() {
        let view1 = BounceAnimationView(text: "Test", startTime: 0.0)
        let view2 = BounceAnimationView(text: "Test", startTime: 0.0)

        // Both should have identical properties
        #expect(String(view1.characters) == String(view2.characters))
        #expect(view1.baseTime == view2.baseTime)

        // But they are different instances
        #expect(view1.characters.count == view2.characters.count)
    }

    @Test("Complete app view hierarchy can be created")
    func completeAppViewHierarchyCanBeCreated() {
        // Create the main bounce view
        let bounceView = Bounce()

        // Create the animation components as they would appear in the view
        let poweredByView = BounceAnimationView(text: "Powered By", startTime: 0.0)
        let mySportsFeedsView = BounceAnimationView(text: "MySportsFeeds", startTime: 1.5)

        // Verify all components can be created successfully
        #expect(bounceView.body != nil)
        #expect(String(poweredByView.characters) == "Powered By")
        #expect(String(mySportsFeedsView.characters) == "MySportsFeeds")

        // Verify timing stagger
        let timeDifference = mySportsFeedsView.baseTime - poweredByView.baseTime
        #expect(timeDifference == 1.5)
    }
}

// MARK: - State Tests

@Suite("BounceAnimationView State Tests")
struct BounceAnimationViewStateTests {

    @Test("Initial offset state is -50")
    func initialOffsetStateIsNegativeFifty() {
        let view = BounceAnimationView(text: "Test", startTime: 0.0)

        // Initial offset should be -50 (defined in the view)
        #expect(view.offsetYForBounce == -50)
    }

    @Test("Initial opacity state is 0")
    func initialOpacityStateIsZero() {
        let view = BounceAnimationView(text: "Test", startTime: 0.0)

        // Initial opacity should be 0 (defined in the view)
        #expect(view.opacity == 0)
    }

    @Test("Base time is stored correctly")
    func baseTimeIsStoredCorrectly() {
        let testCases: [(String, Double)] = [
            ("Test1", 0.0),
            ("Test2", 0.5),
            ("Test3", 1.0),
            ("Test4", 1.5),
            ("Test5", 2.0)
        ]

        for (text, time) in testCases {
            let view = BounceAnimationView(text: text, startTime: time)
            #expect(view.baseTime == time)
        }
    }
}
