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

extension OktaContracts5.Api.V1.Users.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            var catalog: OktaContracts5.Api.V1.Users.Roles.Targets.Catalog { get }
            var groups: OktaContracts5.Api.V1.Users.Roles.Targets.Groups { get }
            func list(userId: String, roleAssignmentId: String, _ query: OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery) async throws(Okta.Failure) -> [Okta.RoleTarget]
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Roles.Targets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
        "targets"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("assignmentType")
        public var assignmentType: OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery.AssignmentType?
        public var after: String?
        public var limit: Int64?

        public init(assignmentType: OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery.AssignmentType? = nil, after: String? = nil, limit: Int64? = nil) {
            self.assignmentType = assignmentType
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery.AssignmentType {
    public var description: String { rawValue }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery {
    public enum AssignmentType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user = "USER"
        case group = "GROUP"
    }
}
