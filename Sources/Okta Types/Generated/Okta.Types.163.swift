public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdpDiscoveryPlatformPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [Okta.IdpDiscoveryPlatformConditionEvaluatorPlatform]?
        public var include: [Okta.IdpDiscoveryPlatformConditionEvaluatorPlatform]?

        public init(exclude: [Okta.IdpDiscoveryPlatformConditionEvaluatorPlatform]? = nil, include: [Okta.IdpDiscoveryPlatformConditionEvaluatorPlatform]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}
