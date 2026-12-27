import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationServerPolicyRuleConditions: Hashable, Sendable, JSON.Coded {
        @Named("grantTypes")
        public var grantTypes: Okta.GrantTypePolicyRuleCondition?
        public var people: Okta.AuthorizationServerPolicyPeopleCondition?
        public var scopes: Okta.OAuth2ScopesMediationPolicyRuleCondition?

        public init(grantTypes: Okta.GrantTypePolicyRuleCondition? = nil, people: Okta.AuthorizationServerPolicyPeopleCondition? = nil, scopes: Okta.OAuth2ScopesMediationPolicyRuleCondition? = nil) {
            self.grantTypes = grantTypes
            self.people = people
            self.scopes = scopes
        }
    }
}
