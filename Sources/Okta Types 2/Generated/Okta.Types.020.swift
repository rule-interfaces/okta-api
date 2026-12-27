import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorMethodSignedNonce: Hashable, Sendable, JSON.Coded {
        public var status: Okta.AuthenticatorMethodSignedNonce.Status?
        public var type: Okta.AuthenticatorMethodSignedNonce.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?
        public var settings: Okta.AuthenticatorMethodSignedNonce.Settings?

        public init(
            status: Okta.AuthenticatorMethodSignedNonce.Status? = nil,
            type: Okta.AuthenticatorMethodSignedNonce.TypeValue? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil,
            settings: Okta.AuthenticatorMethodSignedNonce.Settings? = nil
        ) {
            self.status = status
            self.type = type
            self.links = links
            self.settings = settings
        }
    }
}

extension Okta.AuthenticatorMethodSignedNonce.Status {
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

extension Okta.AuthenticatorMethodSignedNonce.TypeValue {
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

extension Okta.AuthenticatorMethodSignedNonce.Settings.Algorithms {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "RS256": .rs256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .rs256: "RS256"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodSignedNonce.Settings.KeyProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "HARDWARE": .hardware
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .hardware: "HARDWARE"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodSignedNonce.Settings.ShowSignInWithOV {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALWAYS": .always
            case "NEVER": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "ALWAYS"
        case .never: "NEVER"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodSignedNonce.Settings {
    public enum Algorithms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case rs256
        case other(String)
    }
}

extension Okta.AuthenticatorMethodSignedNonce.Settings {
    public enum KeyProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case hardware
        case other(String)
    }
}

extension Okta.AuthenticatorMethodSignedNonce.Settings {
    public enum ShowSignInWithOV: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension Okta.AuthenticatorMethodSignedNonce {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorMethodSignedNonce {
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

extension Okta.AuthenticatorMethodSignedNonce {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var algorithms: [Okta.AuthenticatorMethodSignedNonce.Settings.Algorithms]?
        @Named("keyProtection")
        public var keyProtection: Okta.AuthenticatorMethodSignedNonce.Settings.KeyProtection?
        @Named("showSignInWithOV")
        public var showSignInWithOv: Okta.AuthenticatorMethodSignedNonce.Settings.ShowSignInWithOV?

        public init(
            algorithms: [Okta.AuthenticatorMethodSignedNonce.Settings.Algorithms]? = nil,
            keyProtection: Okta.AuthenticatorMethodSignedNonce.Settings.KeyProtection? = nil,
            showSignInWithOv: Okta.AuthenticatorMethodSignedNonce.Settings.ShowSignInWithOV? = nil
        ) {
            self.algorithms = algorithms
            self.keyProtection = keyProtection
            self.showSignInWithOv = showSignInWithOv
        }
    }
}
