public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.Groups.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Activate { get }
            var deactivate: OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Lifecycle: HTTP.Interface {}
