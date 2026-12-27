public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.SecurityEventsProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Activate { get }
            var deactivate: OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle: HTTP.Interface {}
