public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts3.Api.V1.Iam {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceSets: ResourceSets.Interface, Sendable {
        public protocol Interface {
            var bindings: OktaContracts3.Api.V1.Iam.ResourceSets.Bindings { get }
            var resources: OktaContracts3.Api.V1.Iam.ResourceSets.Resources { get }
            func get(_ query: OktaContracts3.Api.V1.Iam.ResourceSets.Request.GetQuery) async throws(Okta.Failure) -> Okta.ResourceSets
            func create(_ request: OktaContracts3.Api.V1.Iam.ResourceSets.Request.Create) async throws(Okta.Failure) -> Okta.ResourceSet
            func get(resourceSetIdOrLabel: String) async throws(Okta.Failure) -> Okta.ResourceSet
            func replace(resourceSetIdOrLabel: String, _ request: OktaContracts3.Api.V1.Iam.ResourceSets.Request.Replace) async throws(Okta.Failure) -> Okta.ResourceSet
            func delete(resourceSetIdOrLabel: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.ResourceSets.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.ResourceSets.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/iam/resource-sets"
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.ResourceSets.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.GetResourceSetIdOrLabel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.ResourceSets.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/iam/resource-sets"
        \.resourceSetIdOrLabel
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var label: String
        public var resources: [String]

        public init(description: String, label: String, resources: [String]) {
            self.description = description
            self.label = label
            self.resources = resources
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var label: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: OktaContracts3.Api.V1.Iam.ResourceSets.Request.Replace.Links?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            label: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: OktaContracts3.Api.V1.Iam.ResourceSets.Request.Replace.Links? = nil
        ) {
            self.created = created
            self.description = description
            self.id = id
            self.label = label
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension OktaContracts3.Api.V1.Iam.ResourceSets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var resources: Okta.HrefObjectResourceSetResourcesLink?
        public var bindings: Okta.HrefObjectBindingsLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, resources: Okta.HrefObjectResourceSetResourcesLink? = nil, bindings: Okta.HrefObjectBindingsLink? = nil) {
            self.`self` = _self
            self.resources = resources
            self.bindings = bindings
        }
    }
}
