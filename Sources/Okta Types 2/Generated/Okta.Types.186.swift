public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRuleConditions: Hashable, Sendable, JSON.Coded {
        public var network: Okta.PolicyNetworkCondition?
        public var people: Okta.PolicyPeopleCondition?

        public init(network: Okta.PolicyNetworkCondition? = nil, people: Okta.PolicyPeopleCondition? = nil) {
            self.network = network
            self.people = people
        }
    }
}
