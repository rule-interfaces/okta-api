public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [Okta.PlatformConditionEvaluatorPlatform]?
        public var include: [Okta.PlatformConditionEvaluatorPlatform]?

        public init(exclude: [Okta.PlatformConditionEvaluatorPlatform]? = nil, include: [Okta.PlatformConditionEvaluatorPlatform]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}
