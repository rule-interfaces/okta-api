public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(appId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Activate: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Activate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "connections/default/lifecycle/activate"
    }
}
