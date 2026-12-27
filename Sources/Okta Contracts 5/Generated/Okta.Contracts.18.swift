public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts5.Api.V1.Sessions.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refresh: Refresh.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(sessionId: String) async throws(Okta.Failure) -> Okta.Session
        }
    }
}

extension OktaContracts5.Api.V1.Sessions.Lifecycle.Refresh: HTTP.Interface {}

extension OktaContracts5.Api.V1.Sessions.Lifecycle.Refresh.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        \.sessionId
        "lifecycle/refresh"
    }
}
