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

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(
                resourceSetIdOrLabel: String,
                roleIdOrLabel: String,
                _ query: OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request.GetResourceSetIdOrLabelRoleIdOrLabelQuery
            ) async throws(Okta.Failure) -> Okta.ResourceSetBindingMembers
            func update(
                resourceSetIdOrLabel: String,
                roleIdOrLabel: String,
                _ request: OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request.Update
            ) async throws(Okta.Failure) -> Okta.ResourceSetBindingEditResponse
            func get(resourceSetIdOrLabel: String, roleIdOrLabel: String, memberId: String) async throws(Okta.Failure) -> Okta.ResourceSetBindingMember
            func delete(resourceSetIdOrLabel: String, roleIdOrLabel: String, memberId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.GetResourceSetIdOrLabelRoleIdOrLabelQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        \.roleIdOrLabel
        "members"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request.GetResourceSetIdOrLabelRoleIdOrLabelQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        \.roleIdOrLabel
        "members"
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request.Update.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.GetResourceSetIdOrLabelRoleIdOrLabelMemberId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        \.roleIdOrLabel
        "members"
        \.memberId
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "bindings"
        \.roleIdOrLabel
        "members"
        \.memberId
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetResourceSetIdOrLabelRoleIdOrLabelQuery: Hashable, Sendable, Form.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var additions: [String]?

        public init(additions: [String]? = nil) {
            self.additions = additions
        }
    }
}
