public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts2.Api.V1.DevicePostureChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [Okta.DevicePostureCheck]
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Default: HTTP.Interface {}

extension OktaContracts2.Api.V1.DevicePostureChecks.Default.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/device-posture-checks/default"
    }
}
