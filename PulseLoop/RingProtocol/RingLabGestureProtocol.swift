import Foundation

enum RingLabGestureMode: String, CaseIterable {
    case off, camera, hid1, hid2

    var title: String {
        switch self {
        case .off: return "Off / reset"
        case .camera: return "Shake test"
        case .hid1: return "Air control 1 (experimental)"
        case .hid2: return "Air control 2 (experimental)"
        }
    }
}

/// Camera commands: https://jw-tech.fr/en/blog/smart-ring-reverse-engineering
/// HID hypotheses: https://github.com/saksham2001/Smart-Ring-Protocol/blob/main/Protocol.md
/// Exact allowlist only, no arbitrary writes. Hardware validation on Anko is pending.
enum RingLabGestureProtocol {
    static func isShake(_ data: Data) -> Bool {
        data.count == 20 && Array(data.prefix(2)) == [0x06, 0x02]
    }

    static func commands(from old: RingLabGestureMode, to mode: RingLabGestureMode) -> [Data] {
        // Always reset both modes when explicitly selecting Off, even after an app restart.
        if mode == .off { return [camera(false), hid(nil)] }
        if old == mode { return [] }
        switch mode {
        case .off: return []
        case .camera: return [hid(nil), camera(true)]
        case .hid1: return [camera(false), hid(1)]
        case .hid2: return [camera(false), hid(2)]
        }
    }

    private static func camera(_ enabled: Bool) -> Data {
        var bytes = [UInt8](repeating: 0, count: 20)
        bytes[0] = 0x07
        bytes[1] = enabled ? 1 : 0
        return Data(bytes)
    }

    private static func hid(_ mode: UInt8?) -> Data {
        var bytes = [UInt8](repeating: 0, count: 20)
        bytes[0] = 0x52
        if let mode {
            bytes[5] = mode
        } else {
            for index in 5...8 { bytes[index] = 0xff }
        }
        return Data(bytes)
    }
}
