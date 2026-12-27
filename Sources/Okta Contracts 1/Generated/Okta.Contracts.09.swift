public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps.Connections.Default {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Activate { get }
            var deactivate: OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle: HTTP.Interface {}
