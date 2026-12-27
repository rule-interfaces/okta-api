public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var grants: OktaContracts5.Api.V1.Users.Clients.Grants { get }
            var tokens: OktaContracts5.Api.V1.Users.Clients.Tokens { get }
            func list(userId: String) async throws(Okta.Failure) -> [Okta.OAuth2Client]
        }
    }
}

extension OktaContracts5.Api.V1.Users.Clients: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "clients"
    }
}
