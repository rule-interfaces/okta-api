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
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: OktaContracts5.Api.V1.Users.Grants.Request.ListQuery) async throws(Okta.Failure) -> [Okta.OAuth2ScopeConsentGrant]
            func delete(userId: String) async throws(Okta.Failure)
            func get(userId: String, grantId: String, _ query: OktaContracts5.Api.V1.Users.Grants.Request.GetQuery) async throws(Okta.Failure) -> Okta.OAuth2ScopeConsentGrant
            func delete(userId: String, grantId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Grants: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Grants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "grants"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Grants.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Grants.DeleteUserId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "grants"
    }
}

extension OktaContracts5.Api.V1.Users.Grants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "grants"
        \.grantId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Grants.Request.GetQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Grants.DeleteUserIdGrantId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "grants"
        \.grantId
    }
}

extension OktaContracts5.Api.V1.Users.Grants {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("scopeId")
        public var scopeId: String?
        public var expand: String?
        public var after: String?
        public var limit: Int32?

        public init(scopeId: String? = nil, expand: String? = nil, after: String? = nil, limit: Int32? = nil) {
            self.scopeId = scopeId
            self.expand = expand
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts5.Api.V1.Users.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
