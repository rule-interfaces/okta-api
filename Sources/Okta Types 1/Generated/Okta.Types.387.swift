import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserIdentifierConditionEvaluatorPattern: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Okta.UserIdentifierConditionEvaluatorPattern.MatchType?
        public var value: String?

        public init(matchType: Okta.UserIdentifierConditionEvaluatorPattern.MatchType? = nil, value: String? = nil) {
            self.matchType = matchType
            self.value = value
        }
    }
}

extension Okta.UserIdentifierConditionEvaluatorPattern.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTAINS": .contains
            case "EQUALS": .equals
            case "EXPRESSION": .expression
            case "STARTS_WITH": .startsWith
            case "SUFFIX": .suffix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "CONTAINS"
        case .equals: "EQUALS"
        case .expression: "EXPRESSION"
        case .startsWith: "STARTS_WITH"
        case .suffix: "SUFFIX"
        case .other(let value): value
        }
    }
}

extension Okta.UserIdentifierConditionEvaluatorPattern {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case equals
        case expression
        case startsWith
        case suffix
        case other(String)
    }
}
