import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FederatedClaims: FederatedClaims.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Okta.Failure) -> [Okta.FederatedClaim]
            func create(appId: String, _ request: OktaContracts1.Api.V1.Apps.FederatedClaims.Request.Create) async throws(Okta.Failure) -> Okta.FederatedClaim
            func get(appId: String, claimId: String) async throws(Okta.Failure) -> Okta.FederatedClaimRequestBody
            func replace(appId: String, claimId: String, _ request: OktaContracts1.Api.V1.Apps.FederatedClaims.Request.Replace) async throws(Okta.Failure) -> Okta.FederatedClaim
            func delete(appId: String, claimId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.FederatedClaims.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "federated-claims"
    }
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "federated-claims"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.FederatedClaims.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "federated-claims"
        \.claimId
    }
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/apps"
        \.appId
        "federated-claims"
        \.claimId
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.FederatedClaims.Request.Replace.self)
    }
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "federated-claims"
        \.claimId
    }
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var name: String?

        public init(expression: String? = nil, name: String? = nil) {
            self.expression = expression
            self.name = name
        }
    }
}

extension OktaContracts1.Api.V1.Apps.FederatedClaims.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var expression: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var name: String?

        public init(created: String? = nil, expression: String? = nil, id: String? = nil, lastUpdated: String? = nil, name: String? = nil) {
            self.created = created
            self.expression = expression
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
        }
    }
}
