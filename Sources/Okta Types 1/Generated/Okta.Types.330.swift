public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScorePolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var level: Okta.RiskScorePolicyRuleCondition.Level

        public init(level: Okta.RiskScorePolicyRuleCondition.Level) {
            self.level = level
        }
    }
}

extension Okta.RiskScorePolicyRuleCondition.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Okta.RiskScorePolicyRuleCondition {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case low
        case medium
        case high
        case other(String)
    }
}
