enum AudioCaptureMode: String {
    case virtualDevice
    case systemAudio

    init(storedValue: String?) {
        self = storedValue.flatMap(Self.init(rawValue:)) ?? .virtualDevice
    }

    var usesVirtualDevice: Bool { self == .virtualDevice }

    func canStart(virtualDeviceReady: Bool) -> Bool {
        !usesVirtualDevice || virtualDeviceReady
    }
}
