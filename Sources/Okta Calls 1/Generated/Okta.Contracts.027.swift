public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.Oauth2.V1.Clients.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            var catalog: OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog { get }
            var groups: OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups { get }
        }
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets: HTTP.Interface {}
