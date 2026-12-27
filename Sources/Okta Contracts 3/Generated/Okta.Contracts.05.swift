public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts3.Api.V1.Devices.Lifecycle.Activate { get }
            var deactivate: OktaContracts3.Api.V1.Devices.Lifecycle.Deactivate { get }
            var suspend: OktaContracts3.Api.V1.Devices.Lifecycle.Suspend { get }
            var unsuspend: OktaContracts3.Api.V1.Devices.Lifecycle.Unsuspend { get }
        }
    }
}

extension OktaContracts3.Api.V1.Devices.Lifecycle: HTTP.Interface {}
