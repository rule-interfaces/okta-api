public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts3.Api.V1.Devices.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unsuspend: Unsuspend.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(deviceId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Devices.Lifecycle.Unsuspend: HTTP.Interface {}

extension OktaContracts3.Api.V1.Devices.Lifecycle.Unsuspend.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/devices"
        \.deviceId
        "lifecycle/unsuspend"
    }
}
