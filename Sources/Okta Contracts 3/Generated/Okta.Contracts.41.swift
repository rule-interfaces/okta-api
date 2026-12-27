public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts3.Api.V1.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: OktaContracts3.Api.V1.Groups.Users.Request.ListQuery) async throws(Okta.Failure) -> [Okta.User]
            func replace(groupId: String, userId: String) async throws(Okta.Failure)
            func delete(groupId: String, userId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Users: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/groups/rules/{}")
        "api/v1/groups"
        \.groupId
        "users"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Users.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Users.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/groups"
        \.groupId
        "users"
        \.userId
    }
}

extension OktaContracts3.Api.V1.Groups.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups"
        \.groupId
        "users"
        \.userId
    }
}

extension OktaContracts3.Api.V1.Groups.Users {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?

        public init(after: String? = nil, limit: Int32? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}
