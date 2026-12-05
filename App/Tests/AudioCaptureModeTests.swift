import XCTest

final class AudioCaptureModeTests: XCTestCase {
    func testDriverlessCanStartWithoutVirtualDevice() {
        XCTAssertTrue(AudioCaptureMode.systemAudio.canStart(virtualDeviceReady: false))
        XCTAssertFalse(AudioCaptureMode.systemAudio.usesVirtualDevice)
    }

    func testVirtualDeviceModeWaitsForTheDevice() {
        XCTAssertFalse(AudioCaptureMode.virtualDevice.canStart(virtualDeviceReady: false))
        XCTAssertTrue(AudioCaptureMode.virtualDevice.canStart(virtualDeviceReady: true))
        XCTAssertTrue(AudioCaptureMode.virtualDevice.usesVirtualDevice)
    }

    func testMissingOrUnknownPreferenceKeepsVirtualDeviceMode() {
        XCTAssertEqual(AudioCaptureMode(storedValue: nil), .virtualDevice)
        XCTAssertEqual(AudioCaptureMode(storedValue: "unknown"), .virtualDevice)
    }

    func testStoredDriverlessPreferenceIsRestored() {
        XCTAssertEqual(AudioCaptureMode(storedValue: "systemAudio"), .systemAudio)
    }
}
