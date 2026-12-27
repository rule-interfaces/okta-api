public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var v1: OktaContracts.API.Integrations.Api.V1 { get }
        }
    }
}

extension OktaContracts.API.Integrations.Api: HTTP.Interface {}
