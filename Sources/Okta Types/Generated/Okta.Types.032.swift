public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OSAccountWindows: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("deviceId")
        public var deviceId: String
        public var id: String
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var platform: Okta.OSAccountWindows.Platform
        public var status: Okta.OSAccountWindows.Status
        @Named("_links")
        public var links: Okta.OSAccountLinks
        public var profile: Okta.WindowsOSAccountProfile
        @Named("lastSeenAt")
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resourceAlternateId")
        public var resourceAlternateId: String?
        @Named("resourceDisplayName")
        public var resourceDisplayName: Okta.OSAccountDisplayName?
        @Named("resourceId")
        public var resourceId: String?
        @Named("resourceType")
        public var resourceType: String?
        @Named("_embedded")
        public var embedded: Okta.OSAccountEmbedded?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deviceId: String,
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            platform: Okta.OSAccountWindows.Platform,
            status: Okta.OSAccountWindows.Status,
            links: Okta.OSAccountLinks,
            profile: Okta.WindowsOSAccountProfile,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resourceAlternateId: String? = nil,
            resourceDisplayName: Okta.OSAccountDisplayName? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            embedded: Okta.OSAccountEmbedded? = nil
        ) {
            self.created = created
            self.deviceId = deviceId
            self.id = id
            self.lastUpdated = lastUpdated
            self.platform = platform
            self.status = status
            self.links = links
            self.profile = profile
            self.lastSeenAt = lastSeenAt
            self.resourceAlternateId = resourceAlternateId
            self.resourceDisplayName = resourceDisplayName
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.embedded = embedded
        }
    }
}

extension Okta.OSAccountWindows.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MACOS": .macos
            case "WINDOWS": .windows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .macos: "MACOS"
        case .windows: "WINDOWS"
        case .other(let value): value
        }
    }
}

extension Okta.OSAccountWindows.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Okta.OSAccountWindows {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case macos
        case windows
        case other(String)
    }
}

extension Okta.OSAccountWindows {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case other(String)
    }
}
