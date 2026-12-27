public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Integrations.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var apiServices: OktaContracts.API.Integrations.Api.V1.ApiServices { get }
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1: HTTP.Interface {}
