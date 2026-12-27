public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1.Authenticators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Methods: Methods.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle { get }
            func list(authenticatorId: String) async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Authenticators.Methods.Reply.List]
            func get(authenticatorId: String, methodType: String) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Authenticators.Methods.Reply.Get
            func replace(
                authenticatorId: String,
                methodType: String,
                _ request: OktaContracts1.Api.V1.Authenticators.Methods.Request.ReplaceBody
            ) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Authenticators.Methods.Reply.Replace
            func verifyRpIdDomain(authenticatorId: String, methodType: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods: HTTP.Interface {}

extension OktaContracts1.Api.V1.Authenticators.Methods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authenticators"
        \.authenticatorId
        "methods"
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authenticators"
        \.authenticatorId
        "methods"
        \.methodType
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authenticators"
        \.authenticatorId
        "methods"
        \.methodType
        HTTP.Body.json(OktaContracts1.Api.V1.Authenticators.Methods.Request.ReplaceBody.self)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods.VerifyRpIdDomain: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authenticators"
        \.authenticatorId
        "methods"
        \.methodType
        "verify-rp-id-domain"
    }
}

extension OktaContracts1.Api.V1.Authenticators.Methods {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Authenticators.Methods {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Authenticators.Methods.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Authenticators.Methods.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Authenticators.Methods.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Authenticators.Methods.Reply.List {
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

extension OktaContracts1.Api.V1.Authenticators.Methods.Reply.Get {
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

extension OktaContracts1.Api.V1.Authenticators.Methods.Request.ReplaceBody {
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

extension OktaContracts1.Api.V1.Authenticators.Methods.Reply.Replace {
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
