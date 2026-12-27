public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Security.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var securityEvents: OktaContracts.API.Security.Api.V1.SecurityEvents { get }
        }
    }
}

extension OktaContracts.API.Security.Api.V1: HTTP.Interface {}
