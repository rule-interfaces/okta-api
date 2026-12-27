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
    public struct InterclientAllowedApps: InterclientAllowedApps.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Okta.Failure) -> [String]
            func create(appId: String, _ request: OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Request.Create) async throws(Okta.Failure) -> Okta.InterclientTrustMapping
            func delete(appId: String, allowedAppId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.InterclientAllowedApps: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.InterclientAllowedApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "interclient-allowed-apps"
    }
}

extension OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "interclient-allowed-apps"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "interclient-allowed-apps"
        \.allowedAppId
    }
}

extension OktaContracts1.Api.V1.Apps.InterclientAllowedApps {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
