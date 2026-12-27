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

extension OktaContracts3.Api.V1.Groups.Roles.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, roleAssignmentId: String, _ query: OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Request.ListQuery) async throws(Okta.Failure) -> [Okta.Group]
            func replace(groupId: String, roleAssignmentId: String, targetGroupId: String) async throws(Okta.Failure)
            func delete(groupId: String, roleAssignmentId: String, targetGroupId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Groups: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
        "targets/groups"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
        "targets/groups"
        \.targetGroupId
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
        "targets/groups"
        \.targetGroupId
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Groups {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Request {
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
