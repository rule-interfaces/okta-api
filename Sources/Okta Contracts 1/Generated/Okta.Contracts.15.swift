public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(appId: String, keyId: String) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate.Reply.CallAsFunction
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/jwks"
        \.keyId
        "lifecycle/activate"
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate.Reply {
    public enum CallAsFunction: Hashable, Sendable, JSON.Coded {
        indirect case any(Okta.OAuth2ClientJsonSigningKeyResponse)
        indirect case oAuth2ClientJsonEncryptionKeyResponse(Okta.OAuth2ClientJsonEncryptionKeyResponse)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate.Reply.CallAsFunction {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Okta.OAuth2ClientJsonSigningKeyResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .oAuth2ClientJsonEncryptionKeyResponse(try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Okta.OAuth2ClientJsonSigningKeyResponse.coder.json(value)
                case .oAuth2ClientJsonEncryptionKeyResponse(let value): try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
