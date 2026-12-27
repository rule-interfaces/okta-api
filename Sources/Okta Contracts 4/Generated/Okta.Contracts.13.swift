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

extension OktaContracts4.Api.V1.Idps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var credentials: OktaContracts4.Api.V1.Idps.Users.Credentials { get }
            func list(idpId: String, _ query: OktaContracts4.Api.V1.Idps.Users.Request.ListQuery) async throws(Okta.Failure) -> [Okta.IdentityProviderApplicationUser]
            func get(idpId: String, userId: String) async throws(Okta.Failure) -> Okta.IdentityProviderApplicationUser
            func update(idpId: String, userId: String, _ request: OktaContracts4.Api.V1.Idps.Users.Request.Update) async throws(Okta.Failure) -> Okta.IdentityProviderApplicationUser
            func delete(idpId: String, userId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Users: HTTP.Interface {}

extension OktaContracts4.Api.V1.Idps.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps"
        \.idpId
        "users"
        HTTP.Query.form(OktaContracts4.Api.V1.Idps.Users.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps"
        \.idpId
        "users"
        \.userId
    }
}

extension OktaContracts4.Api.V1.Idps.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/idps"
        \.idpId
        "users"
        \.userId
        HTTP.Body.json(OktaContracts4.Api.V1.Idps.Users.Request.Update.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/idps"
        \.idpId
        "users"
        \.userId
    }
}

extension OktaContracts4.Api.V1.Idps.Users {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Idps.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var after: String?
        public var limit: Int64?
        public var expand: String?

        public init(q: String? = nil, after: String? = nil, limit: Int64? = nil, expand: String? = nil) {
            self.q = q
            self.after = after
            self.limit = limit
            self.expand = expand
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?

        public init(externalId: String? = nil) {
            self.externalId = externalId
        }
    }
}
