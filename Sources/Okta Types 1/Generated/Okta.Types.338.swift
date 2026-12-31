public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAndInstancePolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [Okta.AppAndInstanceConditionEvaluatorAppOrInstance]?
        public var include: [Okta.AppAndInstanceConditionEvaluatorAppOrInstance]?

        public init(exclude: [Okta.AppAndInstanceConditionEvaluatorAppOrInstance]? = nil, include: [Okta.AppAndInstanceConditionEvaluatorAppOrInstance]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}
