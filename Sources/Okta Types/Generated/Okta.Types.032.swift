import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceIntegrations: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        public var metadata: Okta.DeviceIntegrationsMetadata?
        public var name: Okta.DeviceIntegrations.Name?
        public var platform: Okta.DeviceIntegrations.Platform?
        public var status: Okta.DeviceIntegrations.Status?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?

        public init(
            displayName: String? = nil,
            id: String? = nil,
            metadata: Okta.DeviceIntegrationsMetadata? = nil,
            name: Okta.DeviceIntegrations.Name? = nil,
            platform: Okta.DeviceIntegrations.Platform? = nil,
            status: Okta.DeviceIntegrations.Status? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil
        ) {
            self.displayName = displayName
            self.id = id
            self.metadata = metadata
            self.name = name
            self.platform = platform
            self.status = status
            self.links = links
        }
    }
}

extension Okta.DeviceIntegrations.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.android.zero.trust": .comAndroidZeroTrust
            case "com.crowdstrike.zta": .comCrowdstrikeZta
            case "com.google.dtc": .comGoogleDtc
            case "com.okta.device.osquery": .comOktaDeviceOsquery
            case "com.okta.deviceidp": .comOktaDeviceidp
            case "com.okta.windowssecuritycenter": .comOktaWindowssecuritycenter
            case "com.okta.workspaceone": .comOktaWorkspaceone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comAndroidZeroTrust: "com.android.zero.trust"
        case .comCrowdstrikeZta: "com.crowdstrike.zta"
        case .comGoogleDtc: "com.google.dtc"
        case .comOktaDeviceOsquery: "com.okta.device.osquery"
        case .comOktaDeviceidp: "com.okta.deviceidp"
        case .comOktaWindowssecuritycenter: "com.okta.windowssecuritycenter"
        case .comOktaWorkspaceone: "com.okta.workspaceone"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceIntegrations.Platform {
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

extension Okta.DeviceIntegrations.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEACTIVATED": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deactivated: "DEACTIVATED"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceIntegrations {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comAndroidZeroTrust
        case comCrowdstrikeZta
        case comGoogleDtc
        case comOktaDeviceOsquery
        case comOktaDeviceidp
        case comOktaWindowssecuritycenter
        case comOktaWorkspaceone
        case other(String)
    }
}

extension Okta.DeviceIntegrations {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case chromeos
        case ios
        case macos
        case windows
        case other(String)
    }
}

extension Okta.DeviceIntegrations {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case other(String)
    }
}
