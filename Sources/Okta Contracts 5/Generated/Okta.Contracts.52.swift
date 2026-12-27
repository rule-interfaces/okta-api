public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.Users.Factors.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                userId: String,
                factorId: String,
                _ request: Okta.UserFactorActivateRequest
            ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate.Reply.CallAsFunction
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "factors"
        \.factorId
        "lifecycle/activate"
        HTTP.Body.json(Okta.UserFactorActivateRequest.self)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate.Reply {
    public enum CallAsFunction: Hashable, Sendable, JSON.Coded {
        indirect case userFactorCall(Okta.UserFactorCall)
        indirect case userFactorEmail(Okta.UserFactorEmail)
        indirect case userFactorSms(Okta.UserFactorSMS)
        indirect case userFactorPush(Okta.UserFactorPush)
        indirect case userFactorTokenSoftwareTotp(Okta.UserFactorTokenSoftwareTOTP)
        indirect case userFactorU2F(Okta.UserFactorU2F)
        indirect case userFactorWebAuthn(Okta.UserFactorWebAuthn)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate.Reply.CallAsFunction {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["factorType"] == .string("call") { return .userFactorCall(try Okta.UserFactorCall.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("email") { return .userFactorEmail(try Okta.UserFactorEmail.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("sms") { return .userFactorSms(try Okta.UserFactorSMS.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("push") { return .userFactorPush(try Okta.UserFactorPush.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("token:software:totp") { return .userFactorTokenSoftwareTotp(try Okta.UserFactorTokenSoftwareTOTP.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("u2f") { return .userFactorU2F(try Okta.UserFactorU2F.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("webauthn") { return .userFactorWebAuthn(try Okta.UserFactorWebAuthn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userFactorCall(let value): try Okta.UserFactorCall.coder.json(value)
                case .userFactorEmail(let value): try Okta.UserFactorEmail.coder.json(value)
                case .userFactorSms(let value): try Okta.UserFactorSMS.coder.json(value)
                case .userFactorPush(let value): try Okta.UserFactorPush.coder.json(value)
                case .userFactorTokenSoftwareTotp(let value): try Okta.UserFactorTokenSoftwareTOTP.coder.json(value)
                case .userFactorU2F(let value): try Okta.UserFactorU2F.coder.json(value)
                case .userFactorWebAuthn(let value): try Okta.UserFactorWebAuthn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
