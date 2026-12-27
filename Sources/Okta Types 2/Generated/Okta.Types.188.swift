import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaSignOnPolicyRuleConditions: Hashable, Sendable, JSON.Coded {
        @Named("authContext")
        public var authContext: Okta.PolicyRuleAuthContextCondition?
        @Named("identityProvider")
        public var identityProvider: Okta.IdentityProviderPolicyRuleCondition?
        public var network: Okta.PolicyNetworkCondition?
        public var people: Okta.PolicyPeopleCondition?

        public init(
            authContext: Okta.PolicyRuleAuthContextCondition? = nil,
            identityProvider: Okta.IdentityProviderPolicyRuleCondition? = nil,
            network: Okta.PolicyNetworkCondition? = nil,
            people: Okta.PolicyPeopleCondition? = nil
        ) {
            self.authContext = authContext
            self.identityProvider = identityProvider
            self.network = network
            self.people = people
        }
    }
}
