import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskPolicyRuleConditions: Hashable, Sendable, JSON.Coded {
        @Named("entityRisk")
        public var entityRisk: Okta.EntityRiskScorePolicyRuleCondition?
        public var people: Okta.PolicyPeopleCondition?
        @Named("riskDetectionTypes")
        public var riskDetectionTypes: Okta.RiskDetectionTypesPolicyRuleCondition?

        public init(entityRisk: Okta.EntityRiskScorePolicyRuleCondition? = nil, people: Okta.PolicyPeopleCondition? = nil, riskDetectionTypes: Okta.RiskDetectionTypesPolicyRuleCondition? = nil) {
            self.entityRisk = entityRisk
            self.people = people
            self.riskDetectionTypes = riskDetectionTypes
        }
    }
}
