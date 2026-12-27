public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(deviceIntegrationId: String) async throws(Okta.Failure) -> Okta.DeviceIntegrations
        }
    }
}

extension OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/device-integrations"
        \.deviceIntegrationId
        "lifecycle/deactivate"
    }
}
