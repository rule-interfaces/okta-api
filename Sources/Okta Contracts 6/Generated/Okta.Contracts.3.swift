public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts6.Api.V1.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts6.Api.V1.Zones.Lifecycle.Activate { get }
            var deactivate: OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts6.Api.V1.Zones.Lifecycle: HTTP.Interface {}
