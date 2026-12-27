public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(securityEventProviderId: String) async throws(Okta.Failure) -> Okta.SecurityEventsProviderResponse
        }
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Activate: HTTP.Interface {}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Activate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/security-events-providers"
        \.securityEventProviderId
        "lifecycle/activate"
    }
}
