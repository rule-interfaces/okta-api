public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Device: Hashable, Sendable, JSON.Coded {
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
        public var status: Okta.Device.Status?
        @Named("_links")
        public var links: Okta.LinksSelfAndFullUsersLifecycle?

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
            status: Okta.Device.Status? = nil,
            links: Okta.LinksSelfAndFullUsersLifecycle? = nil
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
        }
    }
}

extension Okta.Device.Status {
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

extension Okta.Device {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case suspended
        case unsuspended
        case other(String)
    }
}
