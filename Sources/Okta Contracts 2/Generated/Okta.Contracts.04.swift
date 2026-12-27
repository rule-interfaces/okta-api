public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var tokens: OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens { get }
            func list(authServerId: String) async throws(Okta.Failure) -> [Okta.OAuth2Client]
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "clients"
    }
}
