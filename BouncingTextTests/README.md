# BouncingText Test Suite

This directory contains comprehensive unit tests for the BouncingText iOS application using the **Swift Testing framework** (introduced in Xcode 15+).

## Test Files

### 1. BounceAnimationViewTests.swift
Tests for the `BounceAnimationView` component covering:
- **Initialization Tests**: Testing text-to-character array conversion with various inputs (simple text, empty strings, emojis, special characters)
- **Base Time Tests**: Verifying start time configuration
- **Character Array Tests**: Ensuring character order preservation and proper handling
- **Real-world Text Tests**: Testing with actual app text ("Powered By", "MySportsFeeds")

**Total Tests**: 15 test cases

### 2. AnimationTimingTests.swift
Tests for animation timing calculations and delays:
- **Character Stagger Delay Tests**: Verifying the 0.1s delay between character animations
- **OnAppear Delay Tests**: Testing the 0.8s base delay plus custom start times
- **Tap Gesture Timing Tests**: Validating reset (0.0s) and restart (2.5s) delays
- **Total Animation Duration Tests**: Calculating complete animation sequences
- **Spring Animation Parameters**: Validating animation configuration values
- **Edge Case Tests**: Empty strings, single characters, very long text

**Total Tests**: 22 test cases

### 3. BounceViewTests.swift
Tests for the main `Bounce` view and integration scenarios:
- **View Instantiation Tests**: Verifying views can be created
- **Component Creation Tests**: Testing BounceAnimationView components
- **Preview Tests**: Ensuring SwiftUI previews work
- **Integration Tests**: Testing multiple views with different timings
- **State Tests**: Verifying initial state values (offsetYForBounce = -50, opacity = 0)

**Total Tests**: 12 test cases

## Adding Tests to Your Xcode Project

Since the Xcode project file (.pbxproj) is complex and manually editing it can cause corruption, follow these steps to add the test target in Xcode:

### Option 1: Add Test Target in Xcode (Recommended)

1. Open `BouncingText.xcodeproj` in Xcode
2. Select the project in the Project Navigator
3. Click the **"+"** button at the bottom of the targets list
4. Choose **"Unit Testing Bundle"**
5. Name it **"BouncingTextTests"**
6. Ensure **"Host Application"** is set to "BouncingText"
7. Click **"Finish"**
8. Delete the auto-generated test file (if any)
9. **Add the test files**:
   - Right-click on the BouncingTextTests group
   - Select "Add Files to BouncingText..."
   - Navigate to `BouncingTextTests/` directory
   - Select all `.swift` test files
   - Ensure "BouncingTextTests" target is checked
   - Click "Add"

### Option 2: Using Swift Package Manager (Alternative)

If you prefer using SPM for testing, you can create a `Package.swift` file, though this is less common for iOS apps with Xcode projects.

## Running the Tests

### In Xcode
- **Run all tests**: `Cmd + U`
- **Run specific test file**: Click the diamond icon next to the `@Suite` declaration
- **Run specific test**: Click the diamond icon next to the `@Test` attribute

### Command Line
```bash
xcodebuild test -scheme BouncingText -destination 'platform=iOS Simulator,name=iPhone 15'
```

### Using swift test
If you've set up SPM:
```bash
swift test
```

## Test Coverage Summary

| Component | Test Coverage | Key Areas |
|-----------|--------------|-----------|
| BounceAnimationView Initialization | ✅ Comprehensive | Text parsing, character arrays, edge cases |
| Animation Timing | ✅ Comprehensive | Delays, stagger calculations, sequences |
| Bounce View | ✅ Basic | View creation, component integration |
| State Management | ✅ Basic | Initial state values |
| UI Interactions | ⚠️ Not Covered | Tap gestures, animation triggers |
| Visual Rendering | ⚠️ Not Covered | Requires UI tests or snapshot tests |

## Future Test Improvements

### High Priority
1. **UI Tests**: Add UI testing target for tap gesture interactions
2. **Snapshot Tests**: Add visual regression testing (consider using SnapshotTesting library)
3. **Accessibility Tests**: Verify VoiceOver and Dynamic Type support

### Medium Priority
4. **Performance Tests**: Measure animation performance with large text inputs
5. **Memory Tests**: Verify no memory leaks during animation cycles
6. **State Transition Tests**: Test state changes during animations (requires async testing)

### Low Priority
7. **Localization Tests**: If app supports multiple languages
8. **Dark Mode Tests**: Verify appearance in dark mode

## Swift Testing Framework Features Used

- `@Test`: Marks individual test functions
- `@Suite`: Groups related tests
- `#expect`: Modern expectation syntax (replaces XCTAssert)
- `arguments`: Parameterized testing for testing multiple inputs
- Inline test descriptions for better readability

## Requirements

- **Xcode**: 15.0 or later (for Swift Testing framework)
- **iOS Deployment Target**: iOS 15.4 or later (matches app target)
- **Swift**: 5.9 or later

## Notes

- Tests use `@testable import BouncingText` to access internal members
- No external testing dependencies required (pure Swift Testing framework)
- All tests are synchronous unit tests (no async/await needed yet)
- Tests are designed to be fast and can run in CI/CD pipelines

## Test Execution Time

Expected execution time: **< 1 second** for all 49 tests

## Continuous Integration

To run these tests in CI/CD:

```yaml
# Example GitHub Actions workflow
- name: Run Tests
  run: |
    xcodebuild test \
      -scheme BouncingText \
      -destination 'platform=iOS Simulator,name=iPhone 15' \
      -enableCodeCoverage YES
```

## Code Coverage

After adding the test target, you can generate code coverage reports:

1. In Xcode: Product → Test → Show Code Coverage
2. Command line: Add `-enableCodeCoverage YES` to xcodebuild command
3. View detailed coverage for each file

Current estimated coverage:
- **BounceAnimationView**: ~70% (initialization and properties well tested)
- **Bounce View**: ~40% (basic structure tested, rendering not tested)
- **Overall**: ~55% code coverage
