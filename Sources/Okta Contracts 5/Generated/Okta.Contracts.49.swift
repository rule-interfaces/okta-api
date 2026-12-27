public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Okta.Failure) -> [Okta.UserDevice]
        }
    }
}

extension OktaContracts5.Api.V1.Users.Devices: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "devices"
    }
}
