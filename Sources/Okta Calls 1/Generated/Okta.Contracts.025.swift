public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            var apps: OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps { get }
        }
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog: HTTP.Interface {}
