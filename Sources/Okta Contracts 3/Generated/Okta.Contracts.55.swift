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
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts3.Api.V1.Iam.ResourceSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func get(
                resourceSetIdOrLabel: String,
                _ query: OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.GetResourceSetIdOrLabelQuery
            ) async throws(Okta.Failure) -> Okta.ResourceSetResources
            func create(resourceSetIdOrLabel: String, _ request: OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Create) async throws(Okta.Failure) -> Okta.ResourceSetResource
            func update(resourceSetIdOrLabel: String, _ request: OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Update) async throws(Okta.Failure) -> Okta.ResourceSet
            func get(resourceSetIdOrLabel: String, resourceId: String) async throws(Okta.Failure) -> Okta.ResourceSetResource
            func replace(
                resourceSetIdOrLabel: String,
                resourceId: String,
                _ request: OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Replace
            ) async throws(Okta.Failure) -> Okta.ResourceSetResource
            func delete(resourceSetIdOrLabel: String, resourceId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.GetResourceSetIdOrLabelQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "resources"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.GetResourceSetIdOrLabelQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "resources"
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "resources"
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Update.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.GetResourceSetIdOrLabelResourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "resources"
        \.resourceId
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "resources"
        \.resourceId
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        "resources"
        \.resourceId
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetResourceSetIdOrLabelQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?

        public init(after: String? = nil, limit: Int32? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.ResourceConditions
        @Named("resourceOrnOrUrl")
        public var resourceOrnOrUrl: String

        public init(conditions: Okta.ResourceConditions, resourceOrnOrUrl: String) {
            self.conditions = conditions
            self.resourceOrnOrUrl = resourceOrnOrUrl
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var additions: [String]?

        public init(additions: [String]? = nil) {
            self.additions = additions
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.ResourceConditions?

        public init(conditions: Okta.ResourceConditions? = nil) {
            self.conditions = conditions
        }
    }
}
