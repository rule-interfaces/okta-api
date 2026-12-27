public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.TelephonyProviders.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(customTelephonyProviderId: String) async throws(Okta.Failure) -> Okta.CustomTelephonyProviderCredentialResponse
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/telephony-providers"
        \.customTelephonyProviderId
        "lifecycle/deactivate"
    }
}
