public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerPolicyRuleActions: Hashable, Sendable, JSON.Coded {
        public var token: Okta.TokenAuthorizationServerPolicyRuleAction?

        public init(token: Okta.TokenAuthorizationServerPolicyRuleAction? = nil) {
            self.token = token
        }
    }
}
