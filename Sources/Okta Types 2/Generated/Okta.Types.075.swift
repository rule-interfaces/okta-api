public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRuleConditions: Hashable, Sendable, JSON.Coded {
        public var expression: Okta.GroupRuleExpression?
        public var people: Okta.GroupRulePeopleCondition?

        public init(expression: Okta.GroupRuleExpression? = nil, people: Okta.GroupRulePeopleCondition? = nil) {
            self.expression = expression
            self.people = people
        }
    }
}
