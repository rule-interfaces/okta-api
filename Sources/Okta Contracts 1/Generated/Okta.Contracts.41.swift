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

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(appId: String, _ query: OktaContracts1.Api.V1.Apps.Tokens.Request.ListQuery) async throws(Okta.Failure) -> [Okta.OAuth2RefreshToken]
            func delete(appId: String) async throws(Okta.Failure)
            func get(appId: String, tokenId: String, _ query: OktaContracts1.Api.V1.Apps.Tokens.Request.GetQuery) async throws(Okta.Failure) -> Okta.OAuth2RefreshToken
            func delete(appId: String, tokenId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Tokens: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "tokens"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Tokens.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Tokens.DeleteAppId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "tokens"
    }
}

extension OktaContracts1.Api.V1.Apps.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "tokens"
        \.tokenId
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Tokens.Request.GetQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Tokens.DeleteAppIdTokenId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "tokens"
        \.tokenId
    }
}

extension OktaContracts1.Api.V1.Apps.Tokens {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        public var after: String?
        public var limit: Int64?

        public init(expand: String? = nil, after: String? = nil, limit: Int64? = nil) {
            self.expand = expand
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
