public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(appId: String, keyId: String) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate.Reply.CallAsFunction
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/jwks"
        \.keyId
        "lifecycle/deactivate"
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate.Reply {
    public enum CallAsFunction: Hashable, Sendable, JSON.Coded {
        indirect case oAuth2ClientJsonWebKeyRsaResponse(Okta.OAuth2ClientJsonWebKeyRsaResponse)
        indirect case oAuth2ClientJsonWebKeyEcResponse(Okta.OAuth2ClientJsonWebKeyECResponse)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate.Reply.CallAsFunction {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kty"] == .string("RSA") { return .oAuth2ClientJsonWebKeyRsaResponse(try Okta.OAuth2ClientJsonWebKeyRsaResponse.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("EC") { return .oAuth2ClientJsonWebKeyEcResponse(try Okta.OAuth2ClientJsonWebKeyECResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oAuth2ClientJsonWebKeyRsaResponse(let value): try Okta.OAuth2ClientJsonWebKeyRsaResponse.coder.json(value)
                case .oAuth2ClientJsonWebKeyEcResponse(let value): try Okta.OAuth2ClientJsonWebKeyECResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
