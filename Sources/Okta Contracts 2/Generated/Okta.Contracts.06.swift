public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KeyRotate: KeyRotate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                authServerId: String,
                _ request: OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate.RequestValues.CallAsFunction
            ) async throws(Okta.Failure) -> [Okta.AuthorizationServerJsonWebKey]
        }
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate: HTTP.Interface {}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authorizationServers"
        \.authServerId
        "credentials/lifecycle/keyRotate"
        HTTP.Body.json(OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate {
    public enum RequestValues {}
}

extension OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var use: String?

        public init(use: String? = nil) {
            self.use = use
        }
    }
}
