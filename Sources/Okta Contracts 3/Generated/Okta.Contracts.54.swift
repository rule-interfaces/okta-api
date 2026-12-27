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

extension OktaContracts3.Api.V1.Iam.ResourceSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bindings: Bindings.Interface, Sendable {
        public protocol Interface {
            var members: OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members { get }
            func get(resourceSetIdOrLabel: String, _ query: OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request.GetResourceSetIdOrLabelQuery) async throws(Okta.Failure) -> Okta.ResourceSetBindings
            func create(resourceSetIdOrLabel: String, _ request: OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request.Create) async throws(Okta.Failure) -> Okta.ResourceSetBindingEditResponse
            func get(resourceSetIdOrLabel: String, roleIdOrLabel: String) async throws(Okta.Failure) -> Okta.ResourceSetBindingResponse
            func delete(resourceSetIdOrLabel: String, roleIdOrLabel: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.GetResourceSetIdOrLabelQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request.GetResourceSetIdOrLabelQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.GetResourceSetIdOrLabelRoleIdOrLabel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        \.roleIdOrLabel
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        \.roleIdOrLabel
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetResourceSetIdOrLabelQuery: Hashable, Sendable, Form.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var members: [String]?
        public var role: String?

        public init(members: [String]? = nil, role: String? = nil) {
            self.members = members
            self.role = role
        }
    }
}
