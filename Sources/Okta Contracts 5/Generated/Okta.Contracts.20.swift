public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts5.Api.V1.Sessions.Lifecycle { get }
            func get(sessionId: String) async throws(Okta.Failure) -> Okta.Session
            func delete(sessionId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Sessions: HTTP.Interface {}

extension OktaContracts5.Api.V1.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        \.sessionId
    }
}

extension OktaContracts5.Api.V1.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sessions"
        \.sessionId
    }
}
