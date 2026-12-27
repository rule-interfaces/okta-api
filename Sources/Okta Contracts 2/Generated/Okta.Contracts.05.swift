public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(authServerId: String) async throws(Okta.Failure) -> [Okta.AuthorizationServerJsonWebKey]
            func get(authServerId: String, keyId: String) async throws(Okta.Failure) -> Okta.AuthorizationServerJsonWebKey
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "credentials/keys"
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authorizationServers"
        \.authServerId
        "credentials/keys"
        \.keyId
    }
}
