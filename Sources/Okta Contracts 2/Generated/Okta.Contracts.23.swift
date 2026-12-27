public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle { get }
            func list(authServerId: String) async throws(Okta.Failure) -> [Okta.OAuth2ResourceServerJsonWebKey]
            func create(
                authServerId: String,
                _ request: OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create
            ) async throws(Okta.Failure) -> Okta.OAuth2ResourceServerJsonWebKey
            func get(authServerId: String, keyId: String) async throws(Okta.Failure) -> Okta.OAuth2ResourceServerJsonWebKey
            func delete(authServerId: String, keyId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "resourceservercredentials/keys"
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "resourceservercredentials/keys"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "resourceservercredentials/keys"
        \.keyId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "resourceservercredentials/keys"
        \.keyId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var e: String?
        public var kid: String?
        public var kty: String?
        public var n: String?
        public var status: OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create.Status?
        public var use: String?

        public init(
            e: String? = nil,
            kid: String? = nil,
            kty: String? = nil,
            n: String? = nil,
            status: OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create.Status? = nil,
            use: String? = nil
        ) {
            self.e = e
            self.kid = kid
            self.kty = kty
            self.n = n
            self.status = status
            self.use = use
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create.Status {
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

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
