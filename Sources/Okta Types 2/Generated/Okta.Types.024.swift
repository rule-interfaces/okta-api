import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorMethodWithVerifiableProperties: Hashable, Sendable, JSON.Coded {
        public var status: Okta.AuthenticatorMethodWithVerifiableProperties.Status?
        public var type: Okta.AuthenticatorMethodWithVerifiableProperties.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?
        @Named("verifiableProperties")
        public var verifiableProperties: [Okta.AuthenticatorMethodWithVerifiableProperties.VerifiableProperties]?

        public init(
            status: Okta.AuthenticatorMethodWithVerifiableProperties.Status? = nil,
            type: Okta.AuthenticatorMethodWithVerifiableProperties.TypeValue? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil,
            verifiableProperties: [Okta.AuthenticatorMethodWithVerifiableProperties.VerifiableProperties]? = nil
        ) {
            self.status = status
            self.type = type
            self.links = links
            self.verifiableProperties = verifiableProperties
        }
    }
}

extension Okta.AuthenticatorMethodWithVerifiableProperties.Status {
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

extension Okta.AuthenticatorMethodWithVerifiableProperties.TypeValue {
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

extension Okta.AuthenticatorMethodWithVerifiableProperties.VerifiableProperties {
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

extension Okta.AuthenticatorMethodWithVerifiableProperties {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorMethodWithVerifiableProperties {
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

extension Okta.AuthenticatorMethodWithVerifiableProperties {
    public enum VerifiableProperties: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deviceBound
        case hardwareProtected
        case phishingResistant
        case userPresence
        case userVerifying
        case other(String)
    }
}
