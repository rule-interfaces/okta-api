import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            var catalog: OktaContracts5.Api.V1.Users.Factors.Catalog { get }
            var questions: OktaContracts5.Api.V1.Users.Factors.Questions { get }
            var lifecycle: OktaContracts5.Api.V1.Users.Factors.Lifecycle { get }
            var transactions: OktaContracts5.Api.V1.Users.Factors.Transactions { get }
            func list(userId: String) async throws(Okta.Failure) -> [OktaContracts5.Api.V1.Users.Factors.Reply.List]
            func create(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Factors.Request.CreateQuery,
                _ headers: OktaContracts5.Api.V1.Users.Factors.Request.CreateHeaders,
                _ request: OktaContracts5.Api.V1.Users.Factors.Request.CreateBody
            ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Reply.Create
            func get(userId: String, factorId: String) async throws(Okta.Failure) -> Okta.UserFactor
            func delete(userId: String, factorId: String, _ query: OktaContracts5.Api.V1.Users.Factors.Request.DeleteQuery) async throws(Okta.Failure)
            func resend(
                userId: String,
                factorId: String,
                _ query: OktaContracts5.Api.V1.Users.Factors.Request.ResendQuery,
                _ request: OktaContracts5.Api.V1.Users.Factors.Request.ResendBody
            ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Reply.Resend
            func verify(
                userId: String,
                factorId: String,
                _ query: OktaContracts5.Api.V1.Users.Factors.Request.VerifyQuery,
                _ headers: OktaContracts5.Api.V1.Users.Factors.Request.VerifyHeaders,
                _ request: Okta.UserFactorVerifyRequest
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply>
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Factors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "factors"
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "factors"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Factors.Request.CreateQuery.self)
        HTTP.Header.record(OktaContracts5.Api.V1.Users.Factors.Request.CreateHeaders.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Factors.Request.CreateBody.self)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/users/{}/factors/catalog", "api/v1/users/{}/factors/questions")
        "api/v1/users"
        \.userId
        "factors"
        \.factorId
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "factors"
        \.factorId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Factors.Request.DeleteQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Resend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "factors"
        \.factorId
        "resend"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Factors.Request.ResendQuery.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Factors.Request.ResendBody.self)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "factors"
        \.factorId
        "verify"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Factors.Request.VerifyQuery.self)
        HTTP.Header.record(OktaContracts5.Api.V1.Users.Factors.Request.VerifyHeaders.self)
        HTTP.Body.json(Okta.UserFactorVerifyRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply>>, Okta.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply.coder), or: Okta.Failure.refusal)
    }
}

extension OktaContracts5.Api.V1.Users.Factors {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Factors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("updatePhone")
        public var updatePhone: Bool?
        @Named("templateId")
        public var templateId: String?
        @Named("tokenLifetimeSeconds")
        public var tokenLifetimeSeconds: Int32?
        public var activate: Bool?

        public init(updatePhone: Bool? = nil, templateId: String? = nil, tokenLifetimeSeconds: Int32? = nil, activate: Bool? = nil) {
            self.updatePhone = updatePhone
            self.templateId = templateId
            self.tokenLifetimeSeconds = tokenLifetimeSeconds
            self.activate = activate
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts5.Api.V1.Users.Factors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("removeRecoveryEnrollment")
        public var removeRecoveryEnrollment: Bool?

        public init(removeRecoveryEnrollment: Bool? = nil) {
            self.removeRecoveryEnrollment = removeRecoveryEnrollment
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResendQuery: Hashable, Sendable, Form.Coded {
        @Named("templateId")
        public var templateId: String?

        public init(templateId: String? = nil) {
            self.templateId = templateId
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request {
    public enum ResendBody: Hashable, Sendable, JSON.Coded {
        indirect case userFactorCall(Okta.UserFactorCall)
        indirect case userFactorEmail(Okta.UserFactorEmail)
        indirect case userFactorSms(Okta.UserFactorSMS)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct VerifyQuery: Hashable, Sendable, Form.Coded {
        @Named("templateId")
        public var templateId: String?
        @Named("tokenLifetimeSeconds")
        public var tokenLifetimeSeconds: Int32?

        public init(templateId: String? = nil, tokenLifetimeSeconds: Int32? = nil) {
            self.templateId = templateId
            self.tokenLifetimeSeconds = tokenLifetimeSeconds
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request {
    public struct VerifyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xForwardedFor: String?
        public var userAgent: String?
        public var acceptLanguage: String?

        public init(xForwardedFor: String? = nil, userAgent: String? = nil, acceptLanguage: String? = nil) {
            self.xForwardedFor = xForwardedFor
            self.userAgent = userAgent
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.Users.Factors.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts5.Api.V1.Users.Factors.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts5.Api.V1.Users.Factors.Reply {
    public enum Resend: Hashable, Sendable, JSON.Coded {
        indirect case userFactorCall(Okta.UserFactorCall)
        indirect case userFactorEmail(Okta.UserFactorEmail)
        indirect case userFactorSms(Okta.UserFactorSMS)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Reply {
    public enum VerifyReply: Hashable, Sendable {
        case ok(Okta.UserFactorVerifyResponse)
        case created(Okta.UserFactorVerifyResponseWaiting)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Reply.List {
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

extension OktaContracts5.Api.V1.Users.Factors.Request.CreateHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts5.Api.V1.Users.Factors.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: String?

        public init(acceptLanguage: String? = nil) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request.CreateBody {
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

extension OktaContracts5.Api.V1.Users.Factors.Reply.Create {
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

extension OktaContracts5.Api.V1.Users.Factors.Request.ResendBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["factorType"] == .string("call") { return .userFactorCall(try Okta.UserFactorCall.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("email") { return .userFactorEmail(try Okta.UserFactorEmail.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("sms") { return .userFactorSms(try Okta.UserFactorSMS.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userFactorCall(let value): try Okta.UserFactorCall.coder.json(value)
                case .userFactorEmail(let value): try Okta.UserFactorEmail.coder.json(value)
                case .userFactorSms(let value): try Okta.UserFactorSMS.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Reply.Resend {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["factorType"] == .string("call") { return .userFactorCall(try Okta.UserFactorCall.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("email") { return .userFactorEmail(try Okta.UserFactorEmail.coder.parse(json: json)) }
                if json.isObject && json["factorType"] == .string("sms") { return .userFactorSms(try Okta.UserFactorSMS.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userFactorCall(let value): try Okta.UserFactorCall.coder.json(value)
                case .userFactorEmail(let value): try Okta.UserFactorEmail.coder.json(value)
                case .userFactorSms(let value): try Okta.UserFactorSMS.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Request.VerifyHeaders {
    public static var names: [String] { ["X-Forwarded-For", "User-Agent", "Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xForwardedFor: values.xForwardedFor, userAgent: values.userAgent, acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(xForwardedFor: xForwardedFor, userAgent: userAgent, acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts5.Api.V1.Users.Factors.Request.VerifyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Forwarded-For")
        public var xForwardedFor: String?
        @Named("User-Agent")
        public var userAgent: String?
        @Named("Accept-Language")
        public var acceptLanguage: String?

        public init(xForwardedFor: String? = nil, userAgent: String? = nil, acceptLanguage: String? = nil) {
            self.xForwardedFor = xForwardedFor
            self.userAgent = userAgent
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply {
    static var coder: HTTP.Reply.Cases<OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Okta.UserFactorVerifyResponse.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Okta.UserFactorVerifyResponseWaiting.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Okta.UserFactorVerifyResponse.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Okta.UserFactorVerifyResponseWaiting.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
