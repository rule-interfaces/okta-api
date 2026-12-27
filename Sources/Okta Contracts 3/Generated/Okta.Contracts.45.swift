public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts3.Api.V1.Iam.Assignees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OktaContracts3.Api.V1.Iam.Assignees.Users.Request.GetQuery) async throws(Okta.Failure) -> Okta.RoleAssignedUsers
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Assignees.Users: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.Assignees.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/assignees/users"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.Assignees.Users.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Assignees.Users {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.Assignees.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?

        public init(after: String? = nil, limit: Int32? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}
