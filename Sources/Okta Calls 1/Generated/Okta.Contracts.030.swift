public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var clients: OktaContracts.API.Oauth2.V1.Clients { get }
        }
    }
}

extension OktaContracts.API.Oauth2.V1: HTTP.Interface {}
