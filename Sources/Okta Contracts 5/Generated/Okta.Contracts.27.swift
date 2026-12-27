public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.TelephonyProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Activate { get }
            var deactivate: OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts5.Api.V1.TelephonyProviders.Lifecycle: HTTP.Interface {}
