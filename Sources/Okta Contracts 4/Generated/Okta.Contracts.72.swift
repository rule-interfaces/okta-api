import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappings: Mappings.Interface, Sendable {
        public protocol Interface {
            func list(policyId: String) async throws(Okta.Failure) -> [Okta.PolicyMapping]
            func create(policyId: String, _ request: OktaContracts4.Api.V1.Policies.Mappings.Request.Create) async throws(Okta.Failure) -> Okta.PolicyMapping
            func get(policyId: String, mappingId: String) async throws(Okta.Failure) -> Okta.PolicyMapping
            func delete(policyId: String, mappingId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Mappings: HTTP.Interface {}

extension OktaContracts4.Api.V1.Policies.Mappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/policies"
        \.policyId
        "mappings"
    }
}

extension OktaContracts4.Api.V1.Policies.Mappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/policies"
        \.policyId
        "mappings"
        HTTP.Body.json(OktaContracts4.Api.V1.Policies.Mappings.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Mappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/policies"
        \.policyId
        "mappings"
        \.mappingId
    }
}

extension OktaContracts4.Api.V1.Policies.Mappings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/policies"
        \.policyId
        "mappings"
        \.mappingId
    }
}

extension OktaContracts4.Api.V1.Policies.Mappings {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Policies.Mappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String?
        @Named("resourceType")
        public var resourceType: String?

        public init(resourceId: String? = nil, resourceType: String? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
        }
    }
}
