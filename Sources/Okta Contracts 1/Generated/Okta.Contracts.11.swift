public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            var `default`: OktaContracts1.Api.V1.Apps.Connections.Default { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Connections: HTTP.Interface {}
