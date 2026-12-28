import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAssuranceWindowsPlatform: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: String?
        @Named("displayRemediationMode")
        public var displayRemediationMode: Okta.DeviceAssuranceWindowsPlatform.DisplayRemediationMode?
        @Named("gracePeriod")
        public var gracePeriod: Okta.GracePeriod?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        public var name: String?
        public var platform: Okta.DeviceAssuranceWindowsPlatform.Platform?
        @Named("_links")
        public var links: Okta.LinksSelf?
        @Named("diskEncryptionType")
        public var diskEncryptionType: Okta.DeviceAssuranceWindowsPlatform.DiskEncryptionType?
        @Named("osVersion")
        public var osVersion: Okta.OSVersionFourComponents?
        @Named("osVersionConstraints")
        public var osVersionConstraints: [Okta.OSVersionConstraint]?
        @Named("screenLockType")
        public var screenLockType: Okta.DeviceAssuranceWindowsPlatform.ScreenLockType?
        @Named("secureHardwarePresent")
        public var secureHardwarePresent: Bool?
        @Named("thirdPartySignalProviders")
        public var thirdPartySignalProviders: Okta.DeviceAssuranceWindowsPlatform.ThirdPartySignalProviders?

        @inline(never)
        public init(
            createdBy: String? = nil,
            createdDate: String? = nil,
            displayRemediationMode: Okta.DeviceAssuranceWindowsPlatform.DisplayRemediationMode? = nil,
            gracePeriod: Okta.GracePeriod? = nil,
            id: String? = nil,
            lastUpdate: String? = nil,
            lastUpdatedBy: String? = nil,
            name: String? = nil,
            platform: Okta.DeviceAssuranceWindowsPlatform.Platform? = nil,
            links: Okta.LinksSelf? = nil,
            diskEncryptionType: Okta.DeviceAssuranceWindowsPlatform.DiskEncryptionType? = nil,
            osVersion: Okta.OSVersionFourComponents? = nil,
            osVersionConstraints: [Okta.OSVersionConstraint]? = nil,
            screenLockType: Okta.DeviceAssuranceWindowsPlatform.ScreenLockType? = nil,
            secureHardwarePresent: Bool? = nil,
            thirdPartySignalProviders: Okta.DeviceAssuranceWindowsPlatform.ThirdPartySignalProviders? = nil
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
            self.diskEncryptionType = diskEncryptionType
            self.osVersion = osVersion
            self.osVersionConstraints = osVersionConstraints
            self.screenLockType = screenLockType
            self.secureHardwarePresent = secureHardwarePresent
            self.thirdPartySignalProviders = thirdPartySignalProviders
        }
    }
}

extension Okta.DeviceAssuranceWindowsPlatform.DisplayRemediationMode {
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

extension Okta.DeviceAssuranceWindowsPlatform.Platform {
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

extension Okta.DeviceAssuranceWindowsPlatform.ScreenLockType.Include {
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

extension Okta.DeviceAssuranceWindowsPlatform.ScreenLockType {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biometric
        case none
        case passcode
        case other(String)
    }
}

extension Okta.DeviceAssuranceWindowsPlatform {
    public enum DisplayRemediationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hide
        case show
        case other(String)
    }
}

extension Okta.DeviceAssuranceWindowsPlatform {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case chromeos
        case ios
        case macos
        case windows
        case other(String)
    }
}

extension Okta.DeviceAssuranceWindowsPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiskEncryptionType: Hashable, Sendable, JSON.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension Okta.DeviceAssuranceWindowsPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenLockType: Hashable, Sendable, JSON.Coded {
        public var include: [Okta.DeviceAssuranceWindowsPlatform.ScreenLockType.Include]?

        public init(include: [Okta.DeviceAssuranceWindowsPlatform.ScreenLockType.Include]? = nil) {
            self.include = include
        }
    }
}

extension Okta.DeviceAssuranceWindowsPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartySignalProviders: Hashable, Sendable, JSON.Coded {
        public var dtc: Okta.DTCWindows?
        @Named("devicePostureIdP")
        public var devicePostureIdP: Okta.DevicePostureIdP?

        public init(dtc: Okta.DTCWindows? = nil, devicePostureIdP: Okta.DevicePostureIdP? = nil) {
            self.dtc = dtc
            self.devicePostureIdP = devicePostureIdP
        }
    }
}
