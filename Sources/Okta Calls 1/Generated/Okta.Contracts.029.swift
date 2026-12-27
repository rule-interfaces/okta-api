public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Oauth2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var roles: OktaContracts.API.Oauth2.V1.Clients.Roles { get }
        }
    }
}

extension OktaContracts.API.Oauth2.V1.Clients: HTTP.Interface {}
