public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var api: OktaContracts.API.Security.Api { get }
        }
    }
}

extension OktaContracts.API.Security: HTTP.Interface {}
