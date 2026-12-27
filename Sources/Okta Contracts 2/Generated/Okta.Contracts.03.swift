public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(
                authServerId: String,
                clientId: String,
                _ query: OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request.ListQuery
            ) async throws(Okta.Failure) -> [Okta.OAuth2RefreshToken]
            func delete(authServerId: String, clientId: String) async throws(Okta.Failure)
            func get(
                authServerId: String,
                clientId: String,
                tokenId: String,
                _ query: OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request.GetQuery
            ) async throws(Okta.Failure) -> Okta.OAuth2RefreshToken
            func delete(authServerId: String, clientId: String, tokenId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "clients"
        \.clientId
        "tokens"
        HTTP.Query.form(OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request.ListQuery.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.DeleteAuthServerIdClientId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "clients"
        \.clientId
        "tokens"
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "clients"
        \.clientId
        "tokens"
        \.tokenId
        HTTP.Query.form(OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request.GetQuery.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.DeleteAuthServerIdClientIdTokenId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authorizationServers"
        \.authServerId
        "clients"
        \.clientId
        "tokens"
        \.tokenId
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens {
    public enum Request {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        public var after: String?
        public var limit: Int32?

        public init(expand: String? = nil, after: String? = nil, limit: Int32? = nil) {
            self.expand = expand
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
