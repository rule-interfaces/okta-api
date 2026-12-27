public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorKeyEmail: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var key: Okta.AuthenticatorKeyEmail.Key?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Okta.AuthenticatorKeyEmail.Status?
        public var type: Okta.AuthenticatorKeyEmail.TypeValue?
        @Named("_links")
        public var links: Okta.AuthenticatorLinks?
        public var settings: Okta.AuthenticatorKeyEmail.Settings?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            key: Okta.AuthenticatorKeyEmail.Key? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Okta.AuthenticatorKeyEmail.Status? = nil,
            type: Okta.AuthenticatorKeyEmail.TypeValue? = nil,
            links: Okta.AuthenticatorLinks? = nil,
            settings: Okta.AuthenticatorKeyEmail.Settings? = nil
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
            self.settings = settings
        }
    }
}

extension Okta.AuthenticatorKeyEmail.Key {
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

extension Okta.AuthenticatorKeyEmail.Status {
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

extension Okta.AuthenticatorKeyEmail.TypeValue {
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

extension Okta.AuthenticatorKeyEmail.Settings.AllowedFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "none": .none
            case "recovery": .recovery
            case "sso": .sso
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .none: "none"
        case .recovery: "recovery"
        case .sso: "sso"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorKeyEmail.Settings {
    public enum AllowedFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case none
        case recovery
        case sso
        case other(String)
    }
}

extension Okta.AuthenticatorKeyEmail {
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

extension Okta.AuthenticatorKeyEmail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorKeyEmail {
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

extension Okta.AuthenticatorKeyEmail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("allowedFor")
        public var allowedFor: Okta.AuthenticatorKeyEmail.Settings.AllowedFor?
        @Named("tokenLifetimeInMinutes")
        public var tokenLifetimeInMinutes: Double?

        public init(allowedFor: Okta.AuthenticatorKeyEmail.Settings.AllowedFor? = nil, tokenLifetimeInMinutes: Double? = nil) {
            self.allowedFor = allowedFor
            self.tokenLifetimeInMinutes = tokenLifetimeInMinutes
        }
    }
}
