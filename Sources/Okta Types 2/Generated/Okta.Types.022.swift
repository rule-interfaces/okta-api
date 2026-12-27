import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorMethodOtp: Hashable, Sendable, JSON.Coded {
        public var status: Okta.AuthenticatorMethodOtp.Status?
        public var type: Okta.AuthenticatorMethodOtp.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?
        @Named("verifiableProperties")
        public var verifiableProperties: [Okta.AuthenticatorMethodOtp.VerifiableProperties]?
        @Named("acceptableAdjacentIntervals")
        public var acceptableAdjacentIntervals: Int64?
        public var algorithm: Okta.AuthenticatorMethodOtp.Algorithm?
        public var encoding: Okta.AuthenticatorMethodOtp.Encoding?
        @Named("factorProfileId")
        public var factorProfileId: String?
        @Named("passCodeLength")
        public var passCodeLength: Int64?
        public var `protocol`: Okta.AuthenticatorMethodOtp.ProtocolValue?
        @Named("timeIntervalInSeconds")
        public var timeIntervalInSeconds: Int64?

        public init(
            status: Okta.AuthenticatorMethodOtp.Status? = nil,
            type: Okta.AuthenticatorMethodOtp.TypeValue? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil,
            verifiableProperties: [Okta.AuthenticatorMethodOtp.VerifiableProperties]? = nil,
            acceptableAdjacentIntervals: Int64? = nil,
            algorithm: Okta.AuthenticatorMethodOtp.Algorithm? = nil,
            encoding: Okta.AuthenticatorMethodOtp.Encoding? = nil,
            factorProfileId: String? = nil,
            passCodeLength: Int64? = nil,
            protocol: Okta.AuthenticatorMethodOtp.ProtocolValue? = nil,
            timeIntervalInSeconds: Int64? = nil
        ) {
            self.status = status
            self.type = type
            self.links = links
            self.verifiableProperties = verifiableProperties
            self.acceptableAdjacentIntervals = acceptableAdjacentIntervals
            self.algorithm = algorithm
            self.encoding = encoding
            self.factorProfileId = factorProfileId
            self.passCodeLength = passCodeLength
            self.`protocol` = `protocol`
            self.timeIntervalInSeconds = timeIntervalInSeconds
        }
    }
}

extension Okta.AuthenticatorMethodOtp.Status {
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

extension Okta.AuthenticatorMethodOtp.TypeValue {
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

extension Okta.AuthenticatorMethodOtp.VerifiableProperties {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEVICE_BOUND": .deviceBound
            case "HARDWARE_PROTECTED": .hardwareProtected
            case "PHISHING_RESISTANT": .phishingResistant
            case "USER_PRESENCE": .userPresence
            case "USER_VERIFYING": .userVerifying
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deviceBound: "DEVICE_BOUND"
        case .hardwareProtected: "HARDWARE_PROTECTED"
        case .phishingResistant: "PHISHING_RESISTANT"
        case .userPresence: "USER_PRESENCE"
        case .userVerifying: "USER_VERIFYING"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodOtp.Algorithm {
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

extension Okta.AuthenticatorMethodOtp.Encoding {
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

extension Okta.AuthenticatorMethodOtp.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYMANTEC": .symantec
            case "TOTP": .totp
            case "YUBICO": .yubico
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .symantec: "SYMANTEC"
        case .totp: "TOTP"
        case .yubico: "YUBICO"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodOtp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorMethodOtp {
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

extension Okta.AuthenticatorMethodOtp {
    public enum VerifiableProperties: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deviceBound
        case hardwareProtected
        case phishingResistant
        case userPresence
        case userVerifying
        case other(String)
    }
}

extension Okta.AuthenticatorMethodOtp {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hMacSha1
        case hMacSha256
        case hMacSha512
        case other(String)
    }
}

extension Okta.AuthenticatorMethodOtp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base32
        case base64
        case hexadecimal
        case other(String)
    }
}

extension Okta.AuthenticatorMethodOtp {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symantec
        case totp
        case yubico
        case other(String)
    }
}
