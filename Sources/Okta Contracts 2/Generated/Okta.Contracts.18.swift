public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Lifecycle { get }
            func list(authServerId: String, policyId: String) async throws(Okta.Failure) -> [Okta.AuthorizationServerPolicyRule]
            func create(
                authServerId: String,
                policyId: String,
                _ request: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create
            ) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicyRule
            func get(authServerId: String, policyId: String, ruleId: String) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicyRule
            func replace(
                authServerId: String,
                policyId: String,
                ruleId: String,
                _ request: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace
            ) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicyRule
            func delete(authServerId: String, policyId: String, ruleId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
        "rules"
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
        "rules"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
        "rules"
        \.ruleId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
        "rules"
        \.ruleId
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
        "rules"
        \.ruleId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.AuthorizationServerPolicyRuleConditions
        public var name: String
        public let type: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.TypeValue
        public var actions: Okta.AuthorizationServerPolicyRuleActions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Int64?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.Status?
        public var system: Bool?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?

        public init(
            conditions: Okta.AuthorizationServerPolicyRuleConditions,
            name: String,
            actions: Okta.AuthorizationServerPolicyRuleActions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Int64? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.Status? = nil,
            system: Bool? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil
        ) {
            self.conditions = conditions
            self.name = name
            self.actions = actions
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.priority = priority
            self.status = status
            self.system = system
            self.links = links
            self.type = .resourceAccess
        }

        private init(
            conditions: Okta.AuthorizationServerPolicyRuleConditions,
            name: String,
            type: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.TypeValue,
            actions: Okta.AuthorizationServerPolicyRuleActions?,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            id: String?,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            priority: Int64?,
            status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.Status?,
            system: Bool?,
            links: Okta.LinksSelfAndLifecycle?
        ) {
            self.conditions = conditions
            self.name = name
            self.type = type
            self.actions = actions
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.priority = priority
            self.status = status
            self.system = system
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.AuthorizationServerPolicyRuleConditions
        public var name: String
        public let type: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.TypeValue
        public var actions: Okta.AuthorizationServerPolicyRuleActions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Int64?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.Status?
        public var system: Bool?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?

        public init(
            conditions: Okta.AuthorizationServerPolicyRuleConditions,
            name: String,
            actions: Okta.AuthorizationServerPolicyRuleActions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Int64? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.Status? = nil,
            system: Bool? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil
        ) {
            self.conditions = conditions
            self.name = name
            self.actions = actions
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.priority = priority
            self.status = status
            self.system = system
            self.links = links
            self.type = .resourceAccess
        }

        private init(
            conditions: Okta.AuthorizationServerPolicyRuleConditions,
            name: String,
            type: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.TypeValue,
            actions: Okta.AuthorizationServerPolicyRuleActions?,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            id: String?,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            priority: Int64?,
            status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.Status?,
            system: Bool?,
            links: Okta.LinksSelfAndLifecycle?
        ) {
            self.conditions = conditions
            self.name = name
            self.type = type
            self.actions = actions
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.priority = priority
            self.status = status
            self.system = system
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceAccess = "RESOURCE_ACCESS"
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace.TypeValue {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Request.Replace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceAccess = "RESOURCE_ACCESS"
    }
}
