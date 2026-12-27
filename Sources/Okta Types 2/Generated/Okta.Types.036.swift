public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorKeySecurityKey: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var key: Okta.AuthenticatorKeySecurityKey.Key?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Okta.AuthenticatorKeySecurityKey.Status?
        public var type: Okta.AuthenticatorKeySecurityKey.TypeValue?
        @Named("_links")
        public var links: Okta.AuthenticatorLinks?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            key: Okta.AuthenticatorKeySecurityKey.Key? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Okta.AuthenticatorKeySecurityKey.Status? = nil,
            type: Okta.AuthenticatorKeySecurityKey.TypeValue? = nil,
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

extension Okta.AuthenticatorKeySecurityKey.Key {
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

extension Okta.AuthenticatorKeySecurityKey.Status {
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

extension Okta.AuthenticatorKeySecurityKey.TypeValue {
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

extension Okta.AuthenticatorKeySecurityKey {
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

extension Okta.AuthenticatorKeySecurityKey {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorKeySecurityKey {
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
