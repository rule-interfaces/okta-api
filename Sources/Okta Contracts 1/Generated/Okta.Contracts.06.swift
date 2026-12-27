public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1.Apps.Connections.Default {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            func get(appId: String) async throws(Okta.Failure) -> Okta.AppConnectionUserProvisionJWKResponse
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Jwks: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "connections/default/jwks"
    }
}
