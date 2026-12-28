public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenAuthorizationServerPolicyRuleActionInlineHook: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerPolicyRuleGroupCondition: Hashable, Sendable, JSON.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}
