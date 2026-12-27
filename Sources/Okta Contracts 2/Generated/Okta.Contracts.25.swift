import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scopes: Scopes.Interface, Sendable {
        public protocol Interface {
            func list(authServerId: String, _ query: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.ListQuery) async throws(Okta.Failure) -> [Okta.OAuth2Scope]
            func create(authServerId: String, _ request: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create) async throws(Okta.Failure) -> Okta.OAuth2Scope
            func get(authServerId: String, scopeId: String) async throws(Okta.Failure) -> Okta.OAuth2Scope
            func replace(authServerId: String, scopeId: String, _ request: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace) async throws(Okta.Failure) -> Okta.OAuth2Scope
            func delete(authServerId: String, scopeId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "scopes"
        HTTP.Query.form(OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.ListQuery.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "scopes"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "scopes"
        \.scopeId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authorizationServers"
        \.authServerId
        "scopes"
        \.scopeId
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "scopes"
        \.scopeId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var filter: String?
        public var after: String?
        public var limit: Int64?

        public init(q: String? = nil, filter: String? = nil, after: String? = nil, limit: Int64? = nil) {
            self.q = q
            self.filter = filter
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var consent: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.Consent?
        public var `default`: Bool?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        @Named("metadataPublish")
        public var metadataPublish: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.MetadataPublish?
        public var optional: Bool?
        public var system: Bool?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            name: String,
            consent: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.Consent? = nil,
            default: Bool? = nil,
            description: String? = nil,
            displayName: String? = nil,
            id: String? = nil,
            metadataPublish: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.MetadataPublish? = nil,
            optional: Bool? = nil,
            system: Bool? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.name = name
            self.consent = consent
            self.`default` = `default`
            self.description = description
            self.displayName = displayName
            self.id = id
            self.metadataPublish = metadataPublish
            self.optional = optional
            self.system = system
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var consent: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.Consent?
        public var `default`: Bool?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        @Named("metadataPublish")
        public var metadataPublish: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.MetadataPublish?
        public var optional: Bool?
        public var system: Bool?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            name: String,
            consent: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.Consent? = nil,
            default: Bool? = nil,
            description: String? = nil,
            displayName: String? = nil,
            id: String? = nil,
            metadataPublish: OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.MetadataPublish? = nil,
            optional: Bool? = nil,
            system: Bool? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.name = name
            self.consent = consent
            self.`default` = `default`
            self.description = description
            self.displayName = displayName
            self.id = id
            self.metadataPublish = metadataPublish
            self.optional = optional
            self.system = system
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.Consent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLEXIBLE": .flexible
            case "IMPLICIT": .implicit
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flexible: "FLEXIBLE"
        case .implicit: "IMPLICIT"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create.MetadataPublish {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_CLIENTS": .allClients
            case "NO_CLIENTS": .noClients
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allClients: "ALL_CLIENTS"
        case .noClients: "NO_CLIENTS"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create {
    public enum Consent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flexible
        case implicit
        case required
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Create {
    public enum MetadataPublish: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allClients
        case noClients
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.Consent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLEXIBLE": .flexible
            case "IMPLICIT": .implicit
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flexible: "FLEXIBLE"
        case .implicit: "IMPLICIT"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace.MetadataPublish {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_CLIENTS": .allClients
            case "NO_CLIENTS": .noClients
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allClients: "ALL_CLIENTS"
        case .noClients: "NO_CLIENTS"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace {
    public enum Consent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flexible
        case implicit
        case required
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Scopes.Request.Replace {
    public enum MetadataPublish: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allClients
        case noClients
        case other(String)
    }
}
