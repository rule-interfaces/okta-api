import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PossessionConstraint: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethods")
        public var authenticationMethods: [Okta.AuthenticationMethodObject]?
        @Named("excludedAuthenticationMethods")
        public var excludedAuthenticationMethods: JSON?
        public var methods: [Okta.PossessionConstraint.Methods]?
        @Named("reauthenticateIn")
        public var reauthenticateIn: String?
        public var required: Bool?
        public var types: [Okta.PossessionConstraint.Types]?
        @Named("deviceBound")
        public var deviceBound: Okta.PossessionConstraint.DeviceBound?
        @Named("hardwareProtection")
        public var hardwareProtection: Okta.PossessionConstraint.HardwareProtection?
        @Named("phishingResistant")
        public var phishingResistant: Okta.PossessionConstraint.PhishingResistant?
        @Named("userPresence")
        public var userPresence: Okta.PossessionConstraint.UserPresence?
        @Named("userVerification")
        public var userVerification: Okta.PossessionConstraint.UserVerification?
        @Named("userVerificationMethods")
        public var userVerificationMethods: [Okta.PossessionConstraint.UserVerificationMethods]?

        public init(
            authenticationMethods: [Okta.AuthenticationMethodObject]? = nil,
            excludedAuthenticationMethods: JSON? = nil,
            methods: [Okta.PossessionConstraint.Methods]? = nil,
            reauthenticateIn: String? = nil,
            required: Bool? = nil,
            types: [Okta.PossessionConstraint.Types]? = nil,
            deviceBound: Okta.PossessionConstraint.DeviceBound? = nil,
            hardwareProtection: Okta.PossessionConstraint.HardwareProtection? = nil,
            phishingResistant: Okta.PossessionConstraint.PhishingResistant? = nil,
            userPresence: Okta.PossessionConstraint.UserPresence? = nil,
            userVerification: Okta.PossessionConstraint.UserVerification? = nil,
            userVerificationMethods: [Okta.PossessionConstraint.UserVerificationMethods]? = nil
        ) {
            self.authenticationMethods = authenticationMethods
            self.excludedAuthenticationMethods = excludedAuthenticationMethods
            self.methods = methods
            self.reauthenticateIn = reauthenticateIn
            self.required = required
            self.types = types
            self.deviceBound = deviceBound
            self.hardwareProtection = hardwareProtection
            self.phishingResistant = phishingResistant
            self.userPresence = userPresence
            self.userVerification = userVerification
            self.userVerificationMethods = userVerificationMethods
        }
    }
}

extension Okta.PossessionConstraint.Methods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASSWORD": .password
            case "SECURITY_QUESTION": .securityQuestion
            case "SMS": .sms
            case "VOICE": .voice
            case "EMAIL": .email
            case "PUSH": .push
            case "SIGNED_NONCE": .signedNonce
            case "OTP": .otp
            case "TOTP": .totp
            case "WEBAUTHN": .webauthn
            case "DUO": .duo
            case "IDP": .idp
            case "CERT": .cert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "PASSWORD"
        case .securityQuestion: "SECURITY_QUESTION"
        case .sms: "SMS"
        case .voice: "VOICE"
        case .email: "EMAIL"
        case .push: "PUSH"
        case .signedNonce: "SIGNED_NONCE"
        case .otp: "OTP"
        case .totp: "TOTP"
        case .webauthn: "WEBAUTHN"
        case .duo: "DUO"
        case .idp: "IDP"
        case .cert: "CERT"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint.Types {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECURITY_KEY": .securityKey
            case "PHONE": .phone
            case "EMAIL": .email
            case "PASSWORD": .password
            case "SECURITY_QUESTION": .securityQuestion
            case "APP": .app
            case "FEDERATED": .federated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securityKey: "SECURITY_KEY"
        case .phone: "PHONE"
        case .email: "EMAIL"
        case .password: "PASSWORD"
        case .securityQuestion: "SECURITY_QUESTION"
        case .app: "APP"
        case .federated: "FEDERATED"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint.DeviceBound {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint.HardwareProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint.PhishingResistant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint.UserPresence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint.UserVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint.UserVerificationMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIOMETRICS": .biometrics
            case "PIN": .pin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .biometrics: "BIOMETRICS"
        case .pin: "PIN"
        case .other(let value): value
        }
    }
}

extension Okta.PossessionConstraint {
    public enum Methods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case securityQuestion
        case sms
        case voice
        case email
        case push
        case signedNonce
        case otp
        case totp
        case webauthn
        case duo
        case idp
        case cert
        case other(String)
    }
}

extension Okta.PossessionConstraint {
    public enum Types: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityKey
        case phone
        case email
        case password
        case securityQuestion
        case app
        case federated
        case other(String)
    }
}

extension Okta.PossessionConstraint {
    public enum DeviceBound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.PossessionConstraint {
    public enum HardwareProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.PossessionConstraint {
    public enum PhishingResistant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.PossessionConstraint {
    public enum UserPresence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.PossessionConstraint {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.PossessionConstraint {
    public enum UserVerificationMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biometrics
        case pin
        case other(String)
    }
}
