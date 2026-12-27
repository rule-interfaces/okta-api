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
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts2.Api.V1.AuthorizationServers.Policies.Lifecycle { get }
            var rules: OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules { get }
            func list(authServerId: String) async throws(Okta.Failure) -> [Okta.AuthorizationServerPolicy]
            func create(authServerId: String, _ request: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicy
            func get(authServerId: String, policyId: String) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicy
            func replace(
                authServerId: String,
                policyId: String,
                _ request: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace
            ) async throws(Okta.Failure) -> Okta.AuthorizationServerPolicy
            func delete(authServerId: String, policyId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "policies"
        \.policyId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var conditions: Okta.AuthorizationServerPolicyConditions?
        public var description: String?
        public var priority: Int64?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.Status?
        public var system: Bool?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.Links?

        public init(
            id: String? = nil,
            type: String? = nil,
            name: String? = nil,
            conditions: Okta.AuthorizationServerPolicyConditions? = nil,
            description: String? = nil,
            priority: Int64? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.Status? = nil,
            system: Bool? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.Links? = nil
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

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?
        public var conditions: Okta.AuthorizationServerPolicyConditions?
        public var description: String?
        public var priority: Int64?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.Status?
        public var system: Bool?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.Links?

        public init(
            id: String? = nil,
            type: String? = nil,
            name: String? = nil,
            conditions: Okta.AuthorizationServerPolicyConditions? = nil,
            description: String? = nil,
            priority: Int64? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.Status? = nil,
            system: Bool? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.Links? = nil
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

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Create {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Policies.Request.Replace {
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
