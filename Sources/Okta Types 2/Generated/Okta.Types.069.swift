import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAssuranceChromeOSPlatform: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: String?
        @Named("displayRemediationMode")
        public var displayRemediationMode: Okta.DeviceAssuranceChromeOSPlatform.DisplayRemediationMode?
        @Named("gracePeriod")
        public var gracePeriod: Okta.GracePeriod?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        public var name: String?
        public var platform: Okta.DeviceAssuranceChromeOSPlatform.Platform?
        @Named("_links")
        public var links: Okta.LinksSelf?
        @Named("thirdPartySignalProviders")
        public var thirdPartySignalProviders: Okta.DeviceAssuranceChromeOSPlatform.ThirdPartySignalProviders?

        public init(
            createdBy: String? = nil,
            createdDate: String? = nil,
            displayRemediationMode: Okta.DeviceAssuranceChromeOSPlatform.DisplayRemediationMode? = nil,
            gracePeriod: Okta.GracePeriod? = nil,
            id: String? = nil,
            lastUpdate: String? = nil,
            lastUpdatedBy: String? = nil,
            name: String? = nil,
            platform: Okta.DeviceAssuranceChromeOSPlatform.Platform? = nil,
            links: Okta.LinksSelf? = nil,
            thirdPartySignalProviders: Okta.DeviceAssuranceChromeOSPlatform.ThirdPartySignalProviders? = nil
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
            self.thirdPartySignalProviders = thirdPartySignalProviders
        }
    }
}

extension Okta.DeviceAssuranceChromeOSPlatform.DisplayRemediationMode {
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

extension Okta.DeviceAssuranceChromeOSPlatform.Platform {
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

extension Okta.DeviceAssuranceChromeOSPlatform {
    public enum DisplayRemediationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hide
        case show
        case other(String)
    }
}

extension Okta.DeviceAssuranceChromeOSPlatform {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case chromeos
        case ios
        case macos
        case windows
        case other(String)
    }
}

extension Okta.DeviceAssuranceChromeOSPlatform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartySignalProviders: Hashable, Sendable, JSON.Coded {
        public var dtc: Okta.DTCChromeOS?
        @Named("devicePostureIdP")
        public var devicePostureIdP: Okta.DevicePostureIdP?

        public init(dtc: Okta.DTCChromeOS? = nil, devicePostureIdP: Okta.DevicePostureIdP? = nil) {
            self.dtc = dtc
            self.devicePostureIdP = devicePostureIdP
        }
    }
}
