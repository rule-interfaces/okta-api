public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.EventHooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts3.Api.V1.EventHooks.Lifecycle.Activate { get }
            var deactivate: OktaContracts3.Api.V1.EventHooks.Lifecycle.Deactivate { get }
            var verify: OktaContracts3.Api.V1.EventHooks.Lifecycle.Verify { get }
        }
    }
}

extension OktaContracts3.Api.V1.EventHooks.Lifecycle: HTTP.Interface {}
