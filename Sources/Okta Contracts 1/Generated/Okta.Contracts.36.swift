public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts1.Api.V1.Apps.Lifecycle.Activate { get }
            var deactivate: OktaContracts1.Api.V1.Apps.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Lifecycle: HTTP.Interface {}
