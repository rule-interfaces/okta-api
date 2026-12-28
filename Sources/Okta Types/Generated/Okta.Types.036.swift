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
    public struct DeviceList: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.DeviceProfile?
        @Named("resourceAlternateId")
        public var resourceAlternateId: String?
        @Named("resourceDisplayName")
        public var resourceDisplayName: Okta.DeviceDisplayName?
        @Named("resourceId")
        public var resourceId: String?
        @Named("resourceType")
        public var resourceType: String?
        public var status: Okta.DeviceList.Status?
        @Named("_links")
        public var links: Okta.LinksSelfAndFullUsersLifecycle?
        @Named("_embedded")
        public var embedded: Okta.DeviceList.Embedded?

        @inline(never)
        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.DeviceProfile? = nil,
            resourceAlternateId: String? = nil,
            resourceDisplayName: Okta.DeviceDisplayName? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            status: Okta.DeviceList.Status? = nil,
            links: Okta.LinksSelfAndFullUsersLifecycle? = nil,
            embedded: Okta.DeviceList.Embedded? = nil
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.profile = profile
            self.resourceAlternateId = resourceAlternateId
            self.resourceDisplayName = resourceDisplayName
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.status = status
            self.links = links
            self.embedded = embedded
        }
    }
}

extension Okta.DeviceList.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEACTIVATED": .deactivated
            case "SUSPENDED": .suspended
            case "UNSUSPENDED": .unsuspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deactivated: "DEACTIVATED"
        case .suspended: "SUSPENDED"
        case .unsuspended: "UNSUSPENDED"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceList {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case suspended
        case unsuspended
        case other(String)
    }
}

extension Okta.DeviceList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var users: [Okta.DeviceUser]?

        public init(users: [Okta.DeviceUser]? = nil) {
            self.users = users
        }
    }
}
