import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtectionConfiguration: Hashable, Sendable, JSON.Coded {
        public var level: Okta.BotProtectionConfiguration.Level
        public var mode: Okta.BotProtectionConfiguration.Mode
        @Named("enforcementType")
        public var enforcementType: String?
        @Named("supportedFlows")
        public var supportedFlows: [Okta.BotProtectionConfiguration.SupportedFlows]?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            level: Okta.BotProtectionConfiguration.Level,
            mode: Okta.BotProtectionConfiguration.Mode,
            enforcementType: String? = nil,
            supportedFlows: [Okta.BotProtectionConfiguration.SupportedFlows]? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.level = level
            self.mode = mode
            self.enforcementType = enforcementType
            self.supportedFlows = supportedFlows
            self.links = links
        }
    }
}

extension Okta.BotProtectionConfiguration.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "HIGH": .high
            case "LOW": .low
            case "MEDIUM": .medium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .high: "HIGH"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .other(let value): value
        }
    }
}

extension Okta.BotProtectionConfiguration.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENFORCED": .enforced
            case "LOG_ONLY": .logOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enforced: "ENFORCED"
        case .logOnly: "LOG_ONLY"
        case .other(let value): value
        }
    }
}

extension Okta.BotProtectionConfiguration.SupportedFlows {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIGN_IN": .signIn
            case "SSPR": .sspr
            case "SSR": .ssr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signIn: "SIGN_IN"
        case .sspr: "SSPR"
        case .ssr: "SSR"
        case .other(let value): value
        }
    }
}

extension Okta.BotProtectionConfiguration {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case high
        case low
        case medium
        case other(String)
    }
}

extension Okta.BotProtectionConfiguration {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enforced
        case logOnly
        case other(String)
    }
}

extension Okta.BotProtectionConfiguration {
    public enum SupportedFlows: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signIn
        case sspr
        case ssr
        case other(String)
    }
}
