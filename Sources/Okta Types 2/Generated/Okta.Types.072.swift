import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAssuranceAndroidPlatform: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: String?
        @Named("displayRemediationMode")
        public var displayRemediationMode: Okta.DeviceAssuranceAndroidPlatform.DisplayRemediationMode?
        @Named("gracePeriod")
        public var gracePeriod: Okta.GracePeriod?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        public var name: String?
        public var platform: Okta.DeviceAssuranceAndroidPlatform.Platform?
        @Named("_links")
        public var links: Okta.LinksSelf?
        @Named("callerContext")
        public var callerContext: Okta.CallerContext?
        @Named("diskEncryptionType")
        public var diskEncryptionType: Okta.DeviceAssuranceAndroidPlatform.DiskEncryptionType?
        public var jailbreak: Bool?
        @Named("osVersion")
        public var osVersion: Okta.OSVersion?
        @Named("screenLockType")
        public var screenLockType: Okta.DeviceAssuranceAndroidPlatform.ScreenLockType?
        @Named("secureHardwarePresent")
        public var secureHardwarePresent: Bool?
        @Named("thirdPartySignalProviders")
        public var thirdPartySignalProviders: Okta.DeviceAssuranceAndroidPlatform.ThirdPartySignalProviders?

        public init(
            createdBy: String? = nil,
            createdDate: String? = nil,
            displayRemediationMode: Okta.DeviceAssuranceAndroidPlatform.DisplayRemediationMode? = nil,
            gracePeriod: Okta.GracePeriod? = nil,
            id: String? = nil,
            lastUpdate: String? = nil,
            lastUpdatedBy: String? = nil,
            name: String? = nil,
            platform: Okta.DeviceAssuranceAndroidPlatform.Platform? = nil,
            links: Okta.LinksSelf? = nil,
            callerContext: Okta.CallerContext? = nil,
            diskEncryptionType: Okta.DeviceAssuranceAndroidPlatform.DiskEncryptionType? = nil,
            jailbreak: Bool? = nil,
            osVersion: Okta.OSVersion? = nil,
            screenLockType: Okta.DeviceAssuranceAndroidPlatform.ScreenLockType? = nil,
            secureHardwarePresent: Bool? = nil,
            thirdPartySignalProviders: Okta.DeviceAssuranceAndroidPlatform.ThirdPartySignalProviders? = nil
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
            self.callerContext = callerContext
            self.diskEncryptionType = diskEncryptionType
            self.jailbreak = jailbreak
            self.osVersion = osVersion
            self.screenLockType = screenLockType
            self.secureHardwarePresent = secureHardwarePresent
            self.thirdPartySignalProviders = thirdPartySignalProviders
        }
    }
}

extension Okta.DeviceAssuranceAndroidPlatform.DisplayRemediationMode {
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

extension Okta.DeviceAssuranceAndroidPlatform.Platform {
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

extension Okta.DeviceAssuranceAndroidPlatform.DiskEncryptionType.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL": .full
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "FULL"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceAssuranceAndroidPlatform.DiskEncryptionType {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case user
        case other(String)
    }
}

extension Okta.DeviceAssuranceAndroidPlatform.ScreenLockType.Include {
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

extension Okta.DeviceAssuranceAndroidPlatform.ScreenLockType {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biometric
        case none
        case passcode
        case other(String)
    }
}

extension Okta.DeviceAssuranceAndroidPlatform {
    public enum DisplayRemediationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hide
        case show
        case other(String)
    }
}

extension Okta.DeviceAssuranceAndroidPlatform {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case chromeos
        case ios
        case macos
        case windows
        case other(String)
    }
}

extension Okta.DeviceAssuranceAndroidPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiskEncryptionType: Hashable, Sendable, JSON.Coded {
        public var include: [Okta.DeviceAssuranceAndroidPlatform.DiskEncryptionType.Include]?

        public init(include: [Okta.DeviceAssuranceAndroidPlatform.DiskEncryptionType.Include]? = nil) {
            self.include = include
        }
    }
}

extension Okta.DeviceAssuranceAndroidPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenLockType: Hashable, Sendable, JSON.Coded {
        public var include: [Okta.DeviceAssuranceAndroidPlatform.ScreenLockType.Include]?

        public init(include: [Okta.DeviceAssuranceAndroidPlatform.ScreenLockType.Include]? = nil) {
            self.include = include
        }
    }
}

extension Okta.DeviceAssuranceAndroidPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartySignalProviders: Hashable, Sendable, JSON.Coded {
        @Named("androidDeviceTrust")
        public var androidDeviceTrust: Okta.AndroidDeviceTrust?
        @Named("devicePostureIdP")
        public var devicePostureIdP: Okta.DevicePostureIdP?

        public init(androidDeviceTrust: Okta.AndroidDeviceTrust? = nil, devicePostureIdP: Okta.DevicePostureIdP? = nil) {
            self.androidDeviceTrust = androidDeviceTrust
            self.devicePostureIdP = devicePostureIdP
        }
    }
}
