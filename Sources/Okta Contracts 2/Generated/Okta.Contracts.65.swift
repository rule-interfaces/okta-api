public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeviceIntegrations: DeviceIntegrations.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle { get }
            func list() async throws(Okta.Failure) -> [Okta.DeviceIntegrations]
            func get(deviceIntegrationId: String) async throws(Okta.Failure) -> Okta.DeviceIntegrations
        }
    }
}

extension OktaContracts2.Api.V1.DeviceIntegrations: HTTP.Interface {}

extension OktaContracts2.Api.V1.DeviceIntegrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/device-integrations"
    }
}

extension OktaContracts2.Api.V1.DeviceIntegrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/device-integrations"
        \.deviceIntegrationId
    }
}
