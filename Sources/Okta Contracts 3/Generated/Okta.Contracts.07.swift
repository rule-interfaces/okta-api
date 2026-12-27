public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts3.Api.V1.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(deviceId: String) async throws(Okta.Failure) -> [Okta.DeviceUser]
        }
    }
}

extension OktaContracts3.Api.V1.Devices.Users: HTTP.Interface {}

extension OktaContracts3.Api.V1.Devices.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/devices"
        \.deviceId
        "users"
    }
}
