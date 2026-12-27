import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAssuranceIOSPlatform: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: String?
        @Named("displayRemediationMode")
        public var displayRemediationMode: Okta.DeviceAssuranceIOSPlatform.DisplayRemediationMode?
        @Named("gracePeriod")
        public var gracePeriod: Okta.GracePeriod?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        public var name: String?
        public var platform: Okta.DeviceAssuranceIOSPlatform.Platform?
        @Named("_links")
        public var links: Okta.LinksSelf?
        public var jailbreak: Bool?
        @Named("osVersion")
        public var osVersion: Okta.OSVersion?
        @Named("screenLockType")
        public var screenLockType: Okta.DeviceAssuranceIOSPlatform.ScreenLockType?
        @Named("thirdPartySignalProviders")
        public var thirdPartySignalProviders: Okta.DeviceAssuranceIOSPlatform.ThirdPartySignalProviders?

        public init(
            createdBy: String? = nil,
            createdDate: String? = nil,
            displayRemediationMode: Okta.DeviceAssuranceIOSPlatform.DisplayRemediationMode? = nil,
            gracePeriod: Okta.GracePeriod? = nil,
            id: String? = nil,
            lastUpdate: String? = nil,
            lastUpdatedBy: String? = nil,
            name: String? = nil,
            platform: Okta.DeviceAssuranceIOSPlatform.Platform? = nil,
            links: Okta.LinksSelf? = nil,
            jailbreak: Bool? = nil,
            osVersion: Okta.OSVersion? = nil,
            screenLockType: Okta.DeviceAssuranceIOSPlatform.ScreenLockType? = nil,
            thirdPartySignalProviders: Okta.DeviceAssuranceIOSPlatform.ThirdPartySignalProviders? = nil
        ) {
            self.createdBy = createdBy
            self.createdDate = createdDate
            self.displayRemediationMode = displayRemediationMode
            self.gracePeriod = gracePeriod
            self.id = id
            self.lastUpdate = lastUpdate
            self.lastUpdatedBy = lastUpdatedBy
            self.name = name
            self.platform = platform
            self.links = links
            self.jailbreak = jailbreak
            self.osVersion = osVersion
            self.screenLockType = screenLockType
            self.thirdPartySignalProviders = thirdPartySignalProviders
        }
    }
}

extension Okta.DeviceAssuranceIOSPlatform.DisplayRemediationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIDE": .hide
            case "SHOW": .show
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hide: "HIDE"
        case .show: "SHOW"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceAssuranceIOSPlatform.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "CHROMEOS": .chromeos
            case "IOS": .ios
            case "MACOS": .macos
            case "WINDOWS": .windows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .chromeos: "CHROMEOS"
        case .ios: "IOS"
        case .macos: "MACOS"
        case .windows: "WINDOWS"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceAssuranceIOSPlatform.ScreenLockType.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIOMETRIC": .biometric
            case "NONE": .none
            case "PASSCODE": .passcode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .biometric: "BIOMETRIC"
        case .none: "NONE"
        case .passcode: "PASSCODE"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceAssuranceIOSPlatform.ScreenLockType {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biometric
        case none
        case passcode
        case other(String)
    }
}

extension Okta.DeviceAssuranceIOSPlatform {
    public enum DisplayRemediationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hide
        case show
        case other(String)
    }
}

extension Okta.DeviceAssuranceIOSPlatform {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case chromeos
        case ios
        case macos
        case windows
        case other(String)
    }
}

extension Okta.DeviceAssuranceIOSPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenLockType: Hashable, Sendable, JSON.Coded {
        public var include: [Okta.DeviceAssuranceIOSPlatform.ScreenLockType.Include]?

        public init(include: [Okta.DeviceAssuranceIOSPlatform.ScreenLockType.Include]? = nil) {
            self.include = include
        }
    }
}

extension Okta.DeviceAssuranceIOSPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartySignalProviders: Hashable, Sendable, JSON.Coded {
        @Named("devicePostureIdP")
        public var devicePostureIdP: Okta.DevicePostureIdP?

        public init(devicePostureIdP: Okta.DevicePostureIdP? = nil) {
            self.devicePostureIdP = devicePostureIdP
        }
    }
}
