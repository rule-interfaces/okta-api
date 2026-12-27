public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InterclientTargetApps: InterclientTargetApps.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Okta.Failure) -> [String]
        }
    }
}

extension OktaContracts1.Api.V1.Apps.InterclientTargetApps: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.InterclientTargetApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "interclient-target-apps"
    }
}
