public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerPolicyRule: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.AuthorizationServerPolicyRuleActions?
        public var conditions: Okta.AuthorizationServerPolicyRuleConditions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var priority: Int64?
        public var status: Okta.AuthorizationServerPolicyRule.Status?
        public var system: Bool?
        public var type: String?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?

        public init(
            actions: Okta.AuthorizationServerPolicyRuleActions? = nil,
            conditions: Okta.AuthorizationServerPolicyRuleConditions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            status: Okta.AuthorizationServerPolicyRule.Status? = nil,
            system: Bool? = nil,
            type: String? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil
        ) {
            self.actions = actions
            self.conditions = conditions
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.priority = priority
            self.status = status
            self.system = system
            self.type = type
            self.links = links
        }
    }
}

extension Okta.AuthorizationServerPolicyRule.Status {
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

extension Okta.AuthorizationServerPolicyRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
