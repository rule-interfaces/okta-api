public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var conditions: Okta.AuthorizationServerPolicyConditions?
        public var description: String?
        public var priority: Int64?
        public var status: Okta.AuthorizationServerPolicy.Status?
        public var system: Bool?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.AuthorizationServerPolicy.Links?

        public init(
            id: String? = nil,
            type: String? = nil,
            name: String? = nil,
            conditions: Okta.AuthorizationServerPolicyConditions? = nil,
            description: String? = nil,
            priority: Int64? = nil,
            status: Okta.AuthorizationServerPolicy.Status? = nil,
            system: Bool? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.AuthorizationServerPolicy.Links? = nil
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.conditions = conditions
            self.description = description
            self.priority = priority
            self.status = status
            self.system = system
            self.created = created
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.AuthorizationServerPolicy.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.AuthorizationServerPolicy {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthorizationServerPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var activate: Okta.HrefObjectActivateLink?
        public var deactivate: Okta.HrefObjectDeactivateLink?
        public var rules: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, activate: Okta.HrefObjectActivateLink? = nil, deactivate: Okta.HrefObjectDeactivateLink? = nil, rules: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.activate = activate
            self.deactivate = deactivate
            self.rules = rules
        }
    }
}
