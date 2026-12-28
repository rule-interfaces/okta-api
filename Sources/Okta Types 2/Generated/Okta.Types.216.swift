public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserIdentifierPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var attribute: String?
        public var patterns: [Okta.UserIdentifierConditionEvaluatorPattern]?
        public var type: Okta.UserIdentifierPolicyRuleCondition.TypeValue?

        public init(attribute: String? = nil, patterns: [Okta.UserIdentifierConditionEvaluatorPattern]? = nil, type: Okta.UserIdentifierPolicyRuleCondition.TypeValue? = nil) {
            self.attribute = attribute
            self.patterns = patterns
            self.type = type
        }
    }
}

extension Okta.UserIdentifierPolicyRuleCondition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ATTRIBUTE": .attribute
            case "IDENTIFIER": .identifier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attribute: "ATTRIBUTE"
        case .identifier: "IDENTIFIER"
        case .other(let value): value
        }
    }
}

extension Okta.UserIdentifierPolicyRuleCondition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attribute
        case identifier
        case other(String)
    }
}
