import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorMethodTotp: Hashable, Sendable, JSON.Coded {
        public var status: Okta.AuthenticatorMethodTotp.Status?
        public var type: Okta.AuthenticatorMethodTotp.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?
        public var settings: Okta.AuthenticatorMethodTotp.Settings?

        public init(
            status: Okta.AuthenticatorMethodTotp.Status? = nil,
            type: Okta.AuthenticatorMethodTotp.TypeValue? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil,
            settings: Okta.AuthenticatorMethodTotp.Settings? = nil
        ) {
            self.status = status
            self.type = type
            self.links = links
            self.settings = settings
        }
    }
}

extension Okta.AuthenticatorMethodTotp.Status {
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

extension Okta.AuthenticatorMethodTotp.TypeValue {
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

extension Okta.AuthenticatorMethodTotp.Settings.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base32": .base32
            case "base64": .base64
            case "hexadecimal": .hexadecimal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base32: "base32"
        case .base64: "base64"
        case .hexadecimal: "hexadecimal"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodTotp.Settings.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HMacSHA1": .hMacSha1
            case "HMacSHA256": .hMacSha256
            case "HMacSHA512": .hMacSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hMacSha1: "HMacSHA1"
        case .hMacSha256: "HMacSHA256"
        case .hMacSha512: "HMacSHA512"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodTotp.Settings {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base32
        case base64
        case hexadecimal
        case other(String)
    }
}

extension Okta.AuthenticatorMethodTotp.Settings {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hMacSha1
        case hMacSha256
        case hMacSha512
        case other(String)
    }
}

extension Okta.AuthenticatorMethodTotp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorMethodTotp {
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

extension Okta.AuthenticatorMethodTotp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("timeIntervalInSeconds")
        public var timeIntervalInSeconds: Int64?
        public var encoding: Okta.AuthenticatorMethodTotp.Settings.Encoding?
        public var algorithm: Okta.AuthenticatorMethodTotp.Settings.Algorithm?
        @Named("passCodeLength")
        public var passCodeLength: Int64?

        public init(
            timeIntervalInSeconds: Int64? = nil,
            encoding: Okta.AuthenticatorMethodTotp.Settings.Encoding? = nil,
            algorithm: Okta.AuthenticatorMethodTotp.Settings.Algorithm? = nil,
            passCodeLength: Int64? = nil
        ) {
            self.timeIntervalInSeconds = timeIntervalInSeconds
            self.encoding = encoding
            self.algorithm = algorithm
            self.passCodeLength = passCodeLength
        }
    }
}
