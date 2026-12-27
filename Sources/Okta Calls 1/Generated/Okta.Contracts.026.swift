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

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(clientId: String, roleAssignmentId: String, _ query: OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Request.ListQuery) async throws(Okta.Failure) -> [Okta.Group]
            func replace(clientId: String, roleAssignmentId: String, groupId: String) async throws(Okta.Failure)
            func delete(clientId: String, roleAssignmentId: String, groupId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups: HTTP.Interface {}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
        "targets/groups"
        HTTP.Query.form(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Request.ListQuery.self)
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
        "targets/groups"
        \.groupId
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
        "targets/groups"
        \.groupId
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups {
    public enum Request {}
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}
