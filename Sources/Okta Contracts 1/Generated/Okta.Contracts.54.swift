public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticators: Authenticators.Interface, Sendable {
        public protocol Interface {
            var aaguids: OktaContracts1.Api.V1.Authenticators.Aaguids { get }
            var lifecycle: OktaContracts1.Api.V1.Authenticators.Lifecycle { get }
            var methods: OktaContracts1.Api.V1.Authenticators.Methods { get }
            func list() async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Authenticators.Reply.List]
            func create(
                _ query: OktaContracts1.Api.V1.Authenticators.Request.CreateQuery,
                _ request: OktaContracts1.Api.V1.Authenticators.Request.Create
            ) async throws(Okta.Failure) -> Okta.AuthenticatorBase
            func get(authenticatorId: String) async throws(Okta.Failure) -> Okta.AuthenticatorBase
            func replace(authenticatorId: String, _ request: OktaContracts1.Api.V1.Authenticators.Request.Replace) async throws(Okta.Failure) -> Okta.AuthenticatorBase
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators: HTTP.Interface {}

extension OktaContracts1.Api.V1.Authenticators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authenticators"
    }
}

extension OktaContracts1.Api.V1.Authenticators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authenticators"
        HTTP.Query.form(OktaContracts1.Api.V1.Authenticators.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts1.Api.V1.Authenticators.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authenticators"
        \.authenticatorId
    }
}

extension OktaContracts1.Api.V1.Authenticators.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authenticators"
        \.authenticatorId
        HTTP.Body.json(OktaContracts1.Api.V1.Authenticators.Request.Replace.self)
    }
}

extension OktaContracts1.Api.V1.Authenticators {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Authenticators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var activate: Bool?

        public init(activate: Bool? = nil) {
            self.activate = activate
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var key: OktaContracts1.Api.V1.Authenticators.Request.Create.Key?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: OktaContracts1.Api.V1.Authenticators.Request.Create.Status?
        public var type: OktaContracts1.Api.V1.Authenticators.Request.Create.TypeValue?
        @Named("_links")
        public var links: Okta.AuthenticatorLinks?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            key: OktaContracts1.Api.V1.Authenticators.Request.Create.Key? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: OktaContracts1.Api.V1.Authenticators.Request.Create.Status? = nil,
            type: OktaContracts1.Api.V1.Authenticators.Request.Create.TypeValue? = nil,
            links: Okta.AuthenticatorLinks? = nil
        ) {
            self.created = created
            self.description = description
            self.id = id
            self.key = key
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.type = type
            self.links = links
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var key: OktaContracts1.Api.V1.Authenticators.Request.Replace.Key?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: OktaContracts1.Api.V1.Authenticators.Request.Replace.Status?
        public var type: OktaContracts1.Api.V1.Authenticators.Request.Replace.TypeValue?
        @Named("_links")
        public var links: Okta.AuthenticatorLinks?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            key: OktaContracts1.Api.V1.Authenticators.Request.Replace.Key? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: OktaContracts1.Api.V1.Authenticators.Request.Replace.Status? = nil,
            type: OktaContracts1.Api.V1.Authenticators.Request.Replace.TypeValue? = nil,
            links: Okta.AuthenticatorLinks? = nil
        ) {
            self.created = created
            self.description = description
            self.id = id
            self.key = key
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.type = type
            self.links = links
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Authenticators.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case authenticatorKeyCustomApp(Okta.AuthenticatorKeyCustomApp)
        indirect case authenticatorKeyCustomOtp(Okta.AuthenticatorKeyCustomOtp)
        indirect case authenticatorKeyDuo(Okta.AuthenticatorKeyDuo)
        indirect case authenticatorKeyEmail(Okta.AuthenticatorKeyEmail)
        indirect case authenticatorKeyGoogleOtp(Okta.AuthenticatorKeyGoogleOtp)
        indirect case authenticatorKeyExternalIdp(Okta.AuthenticatorKeyExternalIdp)
        indirect case authenticatorKeyPassword(Okta.AuthenticatorKeyPassword)
        indirect case authenticatorKeyOktaVerify(Okta.AuthenticatorKeyOktaVerify)
        indirect case authenticatorKeyOnprem(Okta.AuthenticatorKeyOnprem)
        indirect case authenticatorKeyPhone(Okta.AuthenticatorKeyPhone)
        indirect case authenticatorKeySecurityKey(Okta.AuthenticatorKeySecurityKey)
        indirect case authenticatorKeySecurityQuestion(Okta.AuthenticatorKeySecurityQuestion)
        indirect case authenticatorKeySymantecVip(Okta.AuthenticatorKeySymantecVip)
        indirect case authenticatorKeySmartCard(Okta.AuthenticatorKeySmartCard)
        indirect case authenticatorKeyWebauthn(Okta.AuthenticatorKeyWebauthn)
        indirect case authenticatorKeyYubikey(Okta.AuthenticatorKeyYubikey)
        indirect case authenticatorKeyTac(Okta.AuthenticatorKeyTac)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["key"] == .string("custom_app") { return .authenticatorKeyCustomApp(try Okta.AuthenticatorKeyCustomApp.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("custom_otp") { return .authenticatorKeyCustomOtp(try Okta.AuthenticatorKeyCustomOtp.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("duo") { return .authenticatorKeyDuo(try Okta.AuthenticatorKeyDuo.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("okta_email") { return .authenticatorKeyEmail(try Okta.AuthenticatorKeyEmail.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("google_otp") { return .authenticatorKeyGoogleOtp(try Okta.AuthenticatorKeyGoogleOtp.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("external_idp") { return .authenticatorKeyExternalIdp(try Okta.AuthenticatorKeyExternalIdp.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("okta_password") { return .authenticatorKeyPassword(try Okta.AuthenticatorKeyPassword.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("okta_verify") { return .authenticatorKeyOktaVerify(try Okta.AuthenticatorKeyOktaVerify.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("onprem_mfa") { return .authenticatorKeyOnprem(try Okta.AuthenticatorKeyOnprem.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("phone_number") { return .authenticatorKeyPhone(try Okta.AuthenticatorKeyPhone.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("security_key") { return .authenticatorKeySecurityKey(try Okta.AuthenticatorKeySecurityKey.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("security_question") { return .authenticatorKeySecurityQuestion(try Okta.AuthenticatorKeySecurityQuestion.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("symantec_vip") { return .authenticatorKeySymantecVip(try Okta.AuthenticatorKeySymantecVip.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("smart_card_idp") { return .authenticatorKeySmartCard(try Okta.AuthenticatorKeySmartCard.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("webauthn") { return .authenticatorKeyWebauthn(try Okta.AuthenticatorKeyWebauthn.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("yubikey_token") { return .authenticatorKeyYubikey(try Okta.AuthenticatorKeyYubikey.coder.parse(json: json)) }
                if json.isObject && json["key"] == .string("tac") { return .authenticatorKeyTac(try Okta.AuthenticatorKeyTac.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authenticatorKeyCustomApp(let value): try Okta.AuthenticatorKeyCustomApp.coder.json(value)
                case .authenticatorKeyCustomOtp(let value): try Okta.AuthenticatorKeyCustomOtp.coder.json(value)
                case .authenticatorKeyDuo(let value): try Okta.AuthenticatorKeyDuo.coder.json(value)
                case .authenticatorKeyEmail(let value): try Okta.AuthenticatorKeyEmail.coder.json(value)
                case .authenticatorKeyGoogleOtp(let value): try Okta.AuthenticatorKeyGoogleOtp.coder.json(value)
                case .authenticatorKeyExternalIdp(let value): try Okta.AuthenticatorKeyExternalIdp.coder.json(value)
                case .authenticatorKeyPassword(let value): try Okta.AuthenticatorKeyPassword.coder.json(value)
                case .authenticatorKeyOktaVerify(let value): try Okta.AuthenticatorKeyOktaVerify.coder.json(value)
                case .authenticatorKeyOnprem(let value): try Okta.AuthenticatorKeyOnprem.coder.json(value)
                case .authenticatorKeyPhone(let value): try Okta.AuthenticatorKeyPhone.coder.json(value)
                case .authenticatorKeySecurityKey(let value): try Okta.AuthenticatorKeySecurityKey.coder.json(value)
                case .authenticatorKeySecurityQuestion(let value): try Okta.AuthenticatorKeySecurityQuestion.coder.json(value)
                case .authenticatorKeySymantecVip(let value): try Okta.AuthenticatorKeySymantecVip.coder.json(value)
                case .authenticatorKeySmartCard(let value): try Okta.AuthenticatorKeySmartCard.coder.json(value)
                case .authenticatorKeyWebauthn(let value): try Okta.AuthenticatorKeyWebauthn.coder.json(value)
                case .authenticatorKeyYubikey(let value): try Okta.AuthenticatorKeyYubikey.coder.json(value)
                case .authenticatorKeyTac(let value): try Okta.AuthenticatorKeyTac.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Create.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_app": .customApp
            case "duo": .duo
            case "external_idp": .externalIdp
            case "google_otp": .googleOtp
            case "okta_email": .oktaEmail
            case "okta_password": .oktaPassword
            case "okta_verify": .oktaVerify
            case "onprem_mfa": .onpremMfa
            case "phone_number": .phoneNumber
            case "security_key": .securityKey
            case "security_question": .securityQuestion
            case "smart_card_idp": .smartCardIdp
            case "symantec_vip": .symantecVip
            case "webauthn": .webauthn
            case "yubikey_token": .yubikeyToken
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customApp: "custom_app"
        case .duo: "duo"
        case .externalIdp: "external_idp"
        case .googleOtp: "google_otp"
        case .oktaEmail: "okta_email"
        case .oktaPassword: "okta_password"
        case .oktaVerify: "okta_verify"
        case .onpremMfa: "onprem_mfa"
        case .phoneNumber: "phone_number"
        case .securityKey: "security_key"
        case .securityQuestion: "security_question"
        case .smartCardIdp: "smart_card_idp"
        case .symantecVip: "symantec_vip"
        case .webauthn: "webauthn"
        case .yubikeyToken: "yubikey_token"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "email": .email
            case "federated": .federated
            case "password": .password
            case "phone": .phone
            case "security_key": .securityKey
            case "security_question": .securityQuestion
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .email: "email"
        case .federated: "federated"
        case .password: "password"
        case .phone: "phone"
        case .securityKey: "security_key"
        case .securityQuestion: "security_question"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Create {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customApp
        case duo
        case externalIdp
        case googleOtp
        case oktaEmail
        case oktaPassword
        case oktaVerify
        case onpremMfa
        case phoneNumber
        case securityKey
        case securityQuestion
        case smartCardIdp
        case symantecVip
        case webauthn
        case yubikeyToken
        case tac
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case email
        case federated
        case password
        case phone
        case securityKey
        case securityQuestion
        case tac
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Replace.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_app": .customApp
            case "duo": .duo
            case "external_idp": .externalIdp
            case "google_otp": .googleOtp
            case "okta_email": .oktaEmail
            case "okta_password": .oktaPassword
            case "okta_verify": .oktaVerify
            case "onprem_mfa": .onpremMfa
            case "phone_number": .phoneNumber
            case "security_key": .securityKey
            case "security_question": .securityQuestion
            case "smart_card_idp": .smartCardIdp
            case "symantec_vip": .symantecVip
            case "webauthn": .webauthn
            case "yubikey_token": .yubikeyToken
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customApp: "custom_app"
        case .duo: "duo"
        case .externalIdp: "external_idp"
        case .googleOtp: "google_otp"
        case .oktaEmail: "okta_email"
        case .oktaPassword: "okta_password"
        case .oktaVerify: "okta_verify"
        case .onpremMfa: "onprem_mfa"
        case .phoneNumber: "phone_number"
        case .securityKey: "security_key"
        case .securityQuestion: "security_question"
        case .smartCardIdp: "smart_card_idp"
        case .symantecVip: "symantec_vip"
        case .webauthn: "webauthn"
        case .yubikeyToken: "yubikey_token"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "email": .email
            case "federated": .federated
            case "password": .password
            case "phone": .phone
            case "security_key": .securityKey
            case "security_question": .securityQuestion
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .email: "email"
        case .federated: "federated"
        case .password: "password"
        case .phone: "phone"
        case .securityKey: "security_key"
        case .securityQuestion: "security_question"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Replace {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customApp
        case duo
        case externalIdp
        case googleOtp
        case oktaEmail
        case oktaPassword
        case oktaVerify
        case onpremMfa
        case phoneNumber
        case securityKey
        case securityQuestion
        case smartCardIdp
        case symantecVip
        case webauthn
        case yubikeyToken
        case tac
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case email
        case federated
        case password
        case phone
        case securityKey
        case securityQuestion
        case tac
        case other(String)
    }
}
