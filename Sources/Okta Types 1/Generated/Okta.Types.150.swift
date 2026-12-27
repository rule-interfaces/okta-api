import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidDeviceTrust: Hashable, Sendable, JSON.Coded {
        @Named("deviceIntegrityLevel")
        public var deviceIntegrityLevel: Okta.AndroidDeviceTrust.DeviceIntegrityLevel?
        @Named("networkProxyDisabled")
        public var networkProxyDisabled: Bool?
        @Named("playProtectVerdict")
        public var playProtectVerdict: Okta.AndroidDeviceTrust.PlayProtectVerdict?
        @Named("requireMajorVersionUpdate")
        public var requireMajorVersionUpdate: Bool?
        @Named("screenLockComplexity")
        public var screenLockComplexity: Okta.AndroidDeviceTrust.ScreenLockComplexity?
        @Named("usbDebuggingDisabled")
        public var usbDebuggingDisabled: Bool?
        @Named("wifiSecured")
        public var wifiSecured: Bool?

        public init(
            deviceIntegrityLevel: Okta.AndroidDeviceTrust.DeviceIntegrityLevel? = nil,
            networkProxyDisabled: Bool? = nil,
            playProtectVerdict: Okta.AndroidDeviceTrust.PlayProtectVerdict? = nil,
            requireMajorVersionUpdate: Bool? = nil,
            screenLockComplexity: Okta.AndroidDeviceTrust.ScreenLockComplexity? = nil,
            usbDebuggingDisabled: Bool? = nil,
            wifiSecured: Bool? = nil
        ) {
            self.deviceIntegrityLevel = deviceIntegrityLevel
            self.networkProxyDisabled = networkProxyDisabled
            self.playProtectVerdict = playProtectVerdict
            self.requireMajorVersionUpdate = requireMajorVersionUpdate
            self.screenLockComplexity = screenLockComplexity
            self.usbDebuggingDisabled = usbDebuggingDisabled
            self.wifiSecured = wifiSecured
        }
    }
}

extension Okta.AndroidDeviceTrust.DeviceIntegrityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEETS_BASIC_INTEGRITY": .meetsBasicIntegrity
            case "MEETS_DEVICE_INTEGRITY": .meetsDeviceIntegrity
            case "MEETS_STRONG_INTEGRITY": .meetsStrongIntegrity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .meetsBasicIntegrity: "MEETS_BASIC_INTEGRITY"
        case .meetsDeviceIntegrity: "MEETS_DEVICE_INTEGRITY"
        case .meetsStrongIntegrity: "MEETS_STRONG_INTEGRITY"
        case .other(let value): value
        }
    }
}

extension Okta.AndroidDeviceTrust.PlayProtectVerdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "LOW": .low
            case "MEDIUM": .medium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .other(let value): value
        }
    }
}

extension Okta.AndroidDeviceTrust.ScreenLockComplexity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "LOW": .low
            case "MEDIUM": .medium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .other(let value): value
        }
    }
}

extension Okta.AndroidDeviceTrust {
    public enum DeviceIntegrityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case meetsBasicIntegrity
        case meetsDeviceIntegrity
        case meetsStrongIntegrity
        case other(String)
    }
}

extension Okta.AndroidDeviceTrust {
    public enum PlayProtectVerdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case other(String)
    }
}

extension Okta.AndroidDeviceTrust {
    public enum ScreenLockComplexity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case other(String)
    }
}
