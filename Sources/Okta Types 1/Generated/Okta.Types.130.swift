public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerPolicyPeopleCondition: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.AuthorizationServerPolicyRuleGroupCondition?
        public var users: Okta.AuthorizationServerPolicyRuleUserCondition?

        public init(groups: Okta.AuthorizationServerPolicyRuleGroupCondition? = nil, users: Okta.AuthorizationServerPolicyRuleUserCondition? = nil) {
            self.groups = groups
            self.users = users
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ScopesMediationPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}
