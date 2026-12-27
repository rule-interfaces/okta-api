public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(authServerId: String, keyId: String) async throws(Okta.Failure) -> Okta.OAuth2ResourceServerJsonWebKey
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "resourceservercredentials/keys"
        \.keyId
        "lifecycle/deactivate"
    }
}
