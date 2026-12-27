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
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RealmAssignments: RealmAssignments.Interface, Sendable {
        public protocol Interface {
            var operations: OktaContracts5.Api.V1.RealmAssignments.Operations { get }
            var lifecycle: OktaContracts5.Api.V1.RealmAssignments.Lifecycle { get }
            func list(_ query: OktaContracts5.Api.V1.RealmAssignments.Request.ListQuery) async throws(Okta.Failure) -> [Okta.RealmAssignment]
            func create(_ request: OktaContracts5.Api.V1.RealmAssignments.Request.Create) async throws(Okta.Failure) -> Okta.RealmAssignment
            func get(assignmentId: String) async throws(Okta.Failure) -> Okta.RealmAssignment
            func replace(assignmentId: String, _ request: OktaContracts5.Api.V1.RealmAssignments.Request.Replace) async throws(Okta.Failure) -> Okta.RealmAssignment
            func delete(assignmentId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.RealmAssignments: HTTP.Interface {}

extension OktaContracts5.Api.V1.RealmAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/realm-assignments"
        HTTP.Query.form(OktaContracts5.Api.V1.RealmAssignments.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/realm-assignments"
        HTTP.Body.json(OktaContracts5.Api.V1.RealmAssignments.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/realm-assignments/operations")
        "api/v1/realm-assignments"
        \.assignmentId
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/realm-assignments"
        \.assignmentId
        HTTP.Body.json(OktaContracts5.Api.V1.RealmAssignments.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/realm-assignments"
        \.assignmentId
    }
}

extension OktaContracts5.Api.V1.RealmAssignments {
    public enum Request {}
}

extension OktaContracts5.Api.V1.RealmAssignments.Request {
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

extension OktaContracts5.Api.V1.RealmAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.Actions?
        public var conditions: Okta.Conditions?
        public var name: String?
        public var priority: Int64?

        public init(actions: Okta.Actions? = nil, conditions: Okta.Conditions? = nil, name: String? = nil, priority: Int64? = nil) {
            self.actions = actions
            self.conditions = conditions
            self.name = name
            self.priority = priority
        }
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.Actions?
        public var conditions: Okta.Conditions?
        public var name: String?
        public var priority: Int64?

        public init(actions: Okta.Actions? = nil, conditions: Okta.Conditions? = nil, name: String? = nil, priority: Int64? = nil) {
            self.actions = actions
            self.conditions = conditions
            self.name = name
            self.priority = priority
        }
    }
}
