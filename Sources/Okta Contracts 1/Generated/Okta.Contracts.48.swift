public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1.Authenticators.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(authenticatorId: String) async throws(Okta.Failure) -> Okta.AuthenticatorBase
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts1.Api.V1.Authenticators.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authenticators"
        \.authenticatorId
        "lifecycle/deactivate"
    }
}
