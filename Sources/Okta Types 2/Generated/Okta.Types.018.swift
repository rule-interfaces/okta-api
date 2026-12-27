import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorMethodSimple: Hashable, Sendable, JSON.Coded {
        public var status: Okta.AuthenticatorMethodSimple.Status?
        public var type: Okta.AuthenticatorMethodSimple.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?

        public init(status: Okta.AuthenticatorMethodSimple.Status? = nil, type: Okta.AuthenticatorMethodSimple.TypeValue? = nil, links: Okta.LinksSelfAndLifecycle? = nil) {
            self.status = status
            self.type = type
            self.links = links
        }
    }
}

extension Okta.AuthenticatorMethodSimple.Status {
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

extension Okta.AuthenticatorMethodSimple.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cert": .cert
            case "duo": .duo
            case "email": .email
            case "idp": .idp
            case "otp": .otp
            case "password": .password
            case "push": .push
            case "security_question": .securityQuestion
            case "signed_nonce": .signedNonce
            case "sms": .sms
            case "totp": .totp
            case "voice": .voice
            case "webauthn": .webauthn
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cert: "cert"
        case .duo: "duo"
        case .email: "email"
        case .idp: "idp"
        case .otp: "otp"
        case .password: "password"
        case .push: "push"
        case .securityQuestion: "security_question"
        case .signedNonce: "signed_nonce"
        case .sms: "sms"
        case .totp: "totp"
        case .voice: "voice"
        case .webauthn: "webauthn"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodSimple {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorMethodSimple {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cert
        case duo
        case email
        case idp
        case otp
        case password
        case push
        case securityQuestion
        case signedNonce
        case sms
        case totp
        case voice
        case webauthn
        case tac
        case other(String)
    }
}
