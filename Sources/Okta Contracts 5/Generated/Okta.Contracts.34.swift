public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts5.Api.V1.TrustedOrigins.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(trustedOriginId: String) async throws(Okta.Failure) -> Okta.TrustedOrigin
        }
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/trustedOrigins"
        \.trustedOriginId
        "lifecycle/deactivate"
    }
}
