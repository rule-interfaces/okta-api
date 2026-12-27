public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var api: OktaContracts.API.Integrations.Api { get }
        }
    }
}

extension OktaContracts.API.Integrations: HTTP.Interface {}
