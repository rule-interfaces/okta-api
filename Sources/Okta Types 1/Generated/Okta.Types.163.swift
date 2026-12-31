public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRulePeopleCondition: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.GroupRuleGroupCondition?
        public var users: Okta.GroupRuleUserCondition?

        public init(groups: Okta.GroupRuleGroupCondition? = nil, users: Okta.GroupRuleUserCondition? = nil) {
            self.groups = groups
            self.users = users
        }
    }
}
