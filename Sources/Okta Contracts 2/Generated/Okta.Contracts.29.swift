public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1.Behaviors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts2.Api.V1.Behaviors.Lifecycle.Activate { get }
            var deactivate: OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts2.Api.V1.Behaviors.Lifecycle: HTTP.Interface {}
