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

extension OktaContracts5.Api.V1.RealmAssignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts5.Api.V1.RealmAssignments.Operations.Request.ListQuery) async throws(Okta.Failure) -> [Okta.RealmAssignmentOperationResponse]
            func create(_ request: OktaContracts5.Api.V1.RealmAssignments.Operations.Request.Create) async throws(Okta.Failure) -> Okta.RealmAssignmentOperationResponse
        }
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Operations: HTTP.Interface {}

extension OktaContracts5.Api.V1.RealmAssignments.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/realm-assignments/operations"
        HTTP.Query.form(OktaContracts5.Api.V1.RealmAssignments.Operations.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Operations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/realm-assignments/operations"
        HTTP.Body.json(OktaContracts5.Api.V1.RealmAssignments.Operations.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Operations {
    public enum Request {}
}

extension OktaContracts5.Api.V1.RealmAssignments.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Operations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("assignmentId")
        public var assignmentId: String?

        public init(assignmentId: String? = nil) {
            self.assignmentId = assignmentId
        }
    }
}
