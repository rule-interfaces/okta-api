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

extension OktaContracts5.Api.V1.Users.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, clientId: String, _ query: OktaContracts5.Api.V1.Users.Clients.Tokens.Request.ListQuery) async throws(Okta.Failure) -> [Okta.OAuth2RefreshToken]
            func delete(userId: String, clientId: String) async throws(Okta.Failure)
            func get(userId: String, clientId: String, tokenId: String, _ query: OktaContracts5.Api.V1.Users.Clients.Tokens.Request.GetQuery) async throws(Okta.Failure) -> Okta.OAuth2RefreshToken
            func delete(userId: String, clientId: String, tokenId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Clients.Tokens: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Clients.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "clients"
        \.clientId
        "tokens"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Clients.Tokens.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Clients.Tokens.DeleteUserIdClientId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "clients"
        \.clientId
        "tokens"
    }
}

extension OktaContracts5.Api.V1.Users.Clients.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "clients"
        \.clientId
        "tokens"
        \.tokenId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Clients.Tokens.Request.GetQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Clients.Tokens.DeleteUserIdClientIdTokenId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "clients"
        \.clientId
        "tokens"
        \.tokenId
    }
}

extension OktaContracts5.Api.V1.Users.Clients.Tokens {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Clients.Tokens.Request {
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

extension OktaContracts5.Api.V1.Users.Clients.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
