public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthorizationServers: AuthorizationServers.Interface, Sendable {
        public protocol Interface {
            var associatedServers: OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers { get }
            var claims: OktaContracts2.Api.V1.AuthorizationServers.Claims { get }
            var clients: OktaContracts2.Api.V1.AuthorizationServers.Clients { get }
            var credentials: OktaContracts2.Api.V1.AuthorizationServers.Credentials { get }
            var lifecycle: OktaContracts2.Api.V1.AuthorizationServers.Lifecycle { get }
            var policies: OktaContracts2.Api.V1.AuthorizationServers.Policies { get }
            var resourceservercredentials: OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials { get }
            var scopes: OktaContracts2.Api.V1.AuthorizationServers.Scopes { get }
            func list(_ query: OktaContracts2.Api.V1.AuthorizationServers.Request.ListQuery) async throws(Okta.Failure) -> [Okta.AuthorizationServer]
            func create(_ request: OktaContracts2.Api.V1.AuthorizationServers.Request.Create) async throws(Okta.Failure) -> Okta.AuthorizationServer
            func get(authServerId: String) async throws(Okta.Failure) -> Okta.AuthorizationServer
            func replace(authServerId: String, _ request: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace) async throws(Okta.Failure) -> Okta.AuthorizationServer
            func delete(authServerId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        HTTP.Query.form(OktaContracts2.Api.V1.AuthorizationServers.Request.ListQuery.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authorizationServers"
        \.authServerId
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var limit: Int32?
        public var after: String?

        public init(q: String? = nil, limit: Int32? = nil, after: String? = nil) {
            self.q = q
            self.limit = limit
            self.after = after
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accessTokenEncryptedResponseAlgorithm")
        public var accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.AccessTokenEncryptedResponseAlgorithm?
        public var audiences: [String]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentials: Okta.AuthorizationServerCredentials?
        public var description: String?
        public var id: String?
        public var issuer: String?
        @Named("issuerMode")
        public var issuerMode: String?
        public var jwks: Okta.ResourceServerJsonWebKeys?
        public var jwksUri: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.Status?
        @Named("_links")
        public var links: Okta.AuthServerLinks?

        @inline(never)
        public init(
            accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.AccessTokenEncryptedResponseAlgorithm? = nil,
            audiences: [String]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentials: Okta.AuthorizationServerCredentials? = nil,
            description: String? = nil,
            id: String? = nil,
            issuer: String? = nil,
            issuerMode: String? = nil,
            jwks: Okta.ResourceServerJsonWebKeys? = nil,
            jwksUri: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Request.Create.Status? = nil,
            links: Okta.AuthServerLinks? = nil
        ) {
            self.accessTokenEncryptedResponseAlgorithm = accessTokenEncryptedResponseAlgorithm
            self.audiences = audiences
            self.created = created
            self.credentials = credentials
            self.description = description
            self.id = id
            self.issuer = issuer
            self.issuerMode = issuerMode
            self.jwks = jwks
            self.jwksUri = jwksUri
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("accessTokenEncryptedResponseAlgorithm")
        public var accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.AccessTokenEncryptedResponseAlgorithm?
        public var audiences: [String]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentials: Okta.AuthorizationServerCredentials?
        public var description: String?
        public var id: String?
        public var issuer: String?
        @Named("issuerMode")
        public var issuerMode: String?
        public var jwks: Okta.ResourceServerJsonWebKeys?
        public var jwksUri: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.Status?
        @Named("_links")
        public var links: Okta.AuthServerLinks?

        @inline(never)
        public init(
            accessTokenEncryptedResponseAlgorithm: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.AccessTokenEncryptedResponseAlgorithm? = nil,
            audiences: [String]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentials: Okta.AuthorizationServerCredentials? = nil,
            description: String? = nil,
            id: String? = nil,
            issuer: String? = nil,
            issuerMode: String? = nil,
            jwks: Okta.ResourceServerJsonWebKeys? = nil,
            jwksUri: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.Status? = nil,
            links: Okta.AuthServerLinks? = nil
        ) {
            self.accessTokenEncryptedResponseAlgorithm = accessTokenEncryptedResponseAlgorithm
            self.audiences = audiences
            self.created = created
            self.credentials = credentials
            self.description = description
            self.id = id
            self.issuer = issuer
            self.issuerMode = issuerMode
            self.jwks = jwks
            self.jwksUri = jwksUri
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Create.AccessTokenEncryptedResponseAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA-OAEP-384": .rsaOaep384
            case "RSA-OAEP-512": .rsaOaep512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsaOaep384: "RSA-OAEP-384"
        case .rsaOaep512: "RSA-OAEP-512"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Create.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Create {
    public enum AccessTokenEncryptedResponseAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case rsaOaep384
        case rsaOaep512
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.AccessTokenEncryptedResponseAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA-OAEP-384": .rsaOaep384
            case "RSA-OAEP-512": .rsaOaep512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsaOaep384: "RSA-OAEP-384"
        case .rsaOaep512: "RSA-OAEP-512"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Replace.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Replace {
    public enum AccessTokenEncryptedResponseAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case rsaOaep384
        case rsaOaep512
        case other(String)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
