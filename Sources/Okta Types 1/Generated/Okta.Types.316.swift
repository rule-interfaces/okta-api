public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogBotProtection: Hashable, Sendable, JSON.Coded {
        public var level: Okta.LogBotProtection.Level?

        public init(level: Okta.LogBotProtection.Level? = nil) {
            self.level = level
        }
    }
}

extension Okta.LogBotProtection.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Okta.LogBotProtection {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case other(String)
    }
}
