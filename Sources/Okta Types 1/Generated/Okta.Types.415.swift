import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var method: String
        @Named("hardwareProtection")
        public var hardwareProtection: Okta.AuthenticationMethod.HardwareProtection?
        public var id: String?
        @Named("phishingResistant")
        public var phishingResistant: Okta.AuthenticationMethod.PhishingResistant?
        @Named("userVerification")
        public var userVerification: Okta.AuthenticationMethod.UserVerification?
        @Named("userVerificationMethods")
        public var userVerificationMethods: [Okta.AuthenticationMethod.UserVerificationMethods]?

        public init(
            key: String,
            method: String,
            hardwareProtection: Okta.AuthenticationMethod.HardwareProtection? = nil,
            id: String? = nil,
            phishingResistant: Okta.AuthenticationMethod.PhishingResistant? = nil,
            userVerification: Okta.AuthenticationMethod.UserVerification? = nil,
            userVerificationMethods: [Okta.AuthenticationMethod.UserVerificationMethods]? = nil
        ) {
            self.key = key
            self.method = method
            self.hardwareProtection = hardwareProtection
            self.id = id
            self.phishingResistant = phishingResistant
            self.userVerification = userVerification
            self.userVerificationMethods = userVerificationMethods
        }
    }
}

extension Okta.AuthenticationMethod.HardwareProtection {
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

extension Okta.AuthenticationMethod.PhishingResistant {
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

extension Okta.AuthenticationMethod.UserVerification {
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

extension Okta.AuthenticationMethod.UserVerificationMethods {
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

extension Okta.AuthenticationMethod {
    public enum HardwareProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.AuthenticationMethod {
    public enum PhishingResistant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.AuthenticationMethod {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.AuthenticationMethod {
    public enum UserVerificationMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biometrics
        case pin
        case other(String)
    }
}
