public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Policies.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Activate { get }
            var deactivate: OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Lifecycle: HTTP.Interface {}
