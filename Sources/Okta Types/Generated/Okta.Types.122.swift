public import JSON
public import Okta_Types_1

extension Okta {
    public enum UserFactor: Hashable, Sendable, JSON.Coded {
        indirect case userFactorCall(Okta.UserFactorCall)
        indirect case userFactorEmail(Okta.UserFactorEmail)
        indirect case userFactorPush(Okta.UserFactorPush)
        indirect case userFactorSecurityQuestion(Okta.UserFactorSecurityQuestion)
        indirect case userFactorSms(Okta.UserFactorSMS)
        indirect case userFactorToken(Okta.UserFactorToken)
        indirect case userFactorTokenHardware(Okta.UserFactorTokenHardware)
        indirect case userFactorTokenHotp(Okta.UserFactorTokenHOTP)
        indirect case userFactorTokenSoftwareTotp(Okta.UserFactorTokenSoftwareTOTP)
        indirect case userFactorU2F(Okta.UserFactorU2F)
        indirect case userFactorWeb(Okta.UserFactorWeb)
        indirect case userFactorWebAuthn(Okta.UserFactorWebAuthn)
        case other(JSON)
    }
}

extension Okta.UserFactor {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["factorType"] == .string("call") { return .userFactorCall(try Okta.UserFactorCall.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("email") { return .userFactorEmail(try Okta.UserFactorEmail.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("push") { return .userFactorPush(try Okta.UserFactorPush.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("question") { return .userFactorSecurityQuestion(try Okta.UserFactorSecurityQuestion.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("sms") { return .userFactorSms(try Okta.UserFactorSMS.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("token") { return .userFactorToken(try Okta.UserFactorToken.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("token:hardware") { return .userFactorTokenHardware(try Okta.UserFactorTokenHardware.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("token:hotp") { return .userFactorTokenHotp(try Okta.UserFactorTokenHOTP.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("token:software:totp") { return .userFactorTokenSoftwareTotp(try Okta.UserFactorTokenSoftwareTOTP.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("u2f") { return .userFactorU2F(try Okta.UserFactorU2F.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("web") { return .userFactorWeb(try Okta.UserFactorWeb.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("webauthn") { return .userFactorWebAuthn(try Okta.UserFactorWebAuthn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userFactorCall(let value): try Okta.UserFactorCall.coder.json(value)
                case .userFactorEmail(let value): try Okta.UserFactorEmail.coder.json(value)
                case .userFactorPush(let value): try Okta.UserFactorPush.coder.json(value)
                case .userFactorSecurityQuestion(let value): try Okta.UserFactorSecurityQuestion.coder.json(value)
                case .userFactorSms(let value): try Okta.UserFactorSMS.coder.json(value)
                case .userFactorToken(let value): try Okta.UserFactorToken.coder.json(value)
                case .userFactorTokenHardware(let value): try Okta.UserFactorTokenHardware.coder.json(value)
                case .userFactorTokenHotp(let value): try Okta.UserFactorTokenHOTP.coder.json(value)
                case .userFactorTokenSoftwareTotp(let value): try Okta.UserFactorTokenSoftwareTOTP.coder.json(value)
                case .userFactorU2F(let value): try Okta.UserFactorU2F.coder.json(value)
                case .userFactorWeb(let value): try Okta.UserFactorWeb.coder.json(value)
                case .userFactorWebAuthn(let value): try Okta.UserFactorWebAuthn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
