import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedMethods: Hashable, Sendable, JSON.Coded {
        public var settings: Okta.SupportedMethods.Settings?
        public var status: Okta.SupportedMethods.Status?
        public var type: String?

        public init(settings: Okta.SupportedMethods.Settings? = nil, status: Okta.SupportedMethods.Status? = nil, type: String? = nil) {
            self.settings = settings
            self.status = status
            self.type = type
        }
    }
}

extension Okta.SupportedMethods.Settings.KeyProtection {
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

extension Okta.SupportedMethods.Settings.Algorithms {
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

extension Okta.SupportedMethods.Settings.TransactionTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CIBA": .ciba
            case "LOGIN": .login
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ciba: "CIBA"
        case .login: "LOGIN"
        case .other(let value): value
        }
    }
}

extension Okta.SupportedMethods.Settings {
    public enum KeyProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case hardware
        case other(String)
    }
}

extension Okta.SupportedMethods.Settings {
    public enum Algorithms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case rs256
        case other(String)
    }
}

extension Okta.SupportedMethods.Settings {
    public enum TransactionTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ciba
        case login
        case other(String)
    }
}

extension Okta.SupportedMethods.Status {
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

extension Okta.SupportedMethods {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("keyProtection")
        public var keyProtection: Okta.SupportedMethods.Settings.KeyProtection?
        public var algorithms: [Okta.SupportedMethods.Settings.Algorithms]?
        @Named("transactionTypes")
        public var transactionTypes: [Okta.SupportedMethods.Settings.TransactionTypes]?

        public init(
            keyProtection: Okta.SupportedMethods.Settings.KeyProtection? = nil,
            algorithms: [Okta.SupportedMethods.Settings.Algorithms]? = nil,
            transactionTypes: [Okta.SupportedMethods.Settings.TransactionTypes]? = nil
        ) {
            self.keyProtection = keyProtection
            self.algorithms = algorithms
            self.transactionTypes = transactionTypes
        }
    }
}

extension Okta.SupportedMethods {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
