public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(authenticatorId: String, methodType: String) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate.Reply.CallAsFunction
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authenticators"
        \.authenticatorId
        "methods"
        \.methodType
        "lifecycle/deactivate"
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate.Reply {
    public enum CallAsFunction: Hashable, Sendable, JSON.Coded {
        indirect case authenticatorMethodSimple(Okta.AuthenticatorMethodSimple)
        indirect case authenticatorMethodPush(Okta.AuthenticatorMethodPush)
        indirect case authenticatorMethodSignedNonce(Okta.AuthenticatorMethodSignedNonce)
        indirect case authenticatorMethodTotp(Okta.AuthenticatorMethodTotp)
        indirect case authenticatorMethodOtp(Okta.AuthenticatorMethodOtp)
        indirect case authenticatorMethodWebAuthn(Okta.AuthenticatorMethodWebAuthn)
        indirect case authenticatorMethodWithVerifiableProperties(Okta.AuthenticatorMethodWithVerifiableProperties)
        indirect case authenticatorMethodTac(Okta.AuthenticatorMethodTac)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate.Reply.CallAsFunction {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && (json["type"] == .string("sms")
                        || json["type"] == .string("voice")
                        || json["type"] == .string("email")
                        || json["type"] == .string("password")
                        || json["type"] == .string("security_question"))
                {
                    return .authenticatorMethodSimple(try Okta.AuthenticatorMethodSimple.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("push") { return .authenticatorMethodPush(try Okta.AuthenticatorMethodPush.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("signed_nonce") { return .authenticatorMethodSignedNonce(try Okta.AuthenticatorMethodSignedNonce.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("totp") { return .authenticatorMethodTotp(try Okta.AuthenticatorMethodTotp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otp") { return .authenticatorMethodOtp(try Okta.AuthenticatorMethodOtp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("webauthn") { return .authenticatorMethodWebAuthn(try Okta.AuthenticatorMethodWebAuthn.coder.parse(json: json)) }
                if json.isObject && (json["type"] == .string("idp") || json["type"] == .string("duo") || json["type"] == .string("cert")) {
                    return .authenticatorMethodWithVerifiableProperties(try Okta.AuthenticatorMethodWithVerifiableProperties.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tac") { return .authenticatorMethodTac(try Okta.AuthenticatorMethodTac.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authenticatorMethodSimple(let value): try Okta.AuthenticatorMethodSimple.coder.json(value)
                case .authenticatorMethodPush(let value): try Okta.AuthenticatorMethodPush.coder.json(value)
                case .authenticatorMethodSignedNonce(let value): try Okta.AuthenticatorMethodSignedNonce.coder.json(value)
                case .authenticatorMethodTotp(let value): try Okta.AuthenticatorMethodTotp.coder.json(value)
                case .authenticatorMethodOtp(let value): try Okta.AuthenticatorMethodOtp.coder.json(value)
                case .authenticatorMethodWebAuthn(let value): try Okta.AuthenticatorMethodWebAuthn.coder.json(value)
                case .authenticatorMethodWithVerifiableProperties(let value): try Okta.AuthenticatorMethodWithVerifiableProperties.coder.json(value)
                case .authenticatorMethodTac(let value): try Okta.AuthenticatorMethodTac.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
