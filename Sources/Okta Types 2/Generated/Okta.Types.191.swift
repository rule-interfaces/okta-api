public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorEnrollmentPolicyRuleConditions: Hashable, Sendable, JSON.Coded {
        public var app: Okta.AppAndInstancePolicyRuleCondition?
        public var network: Okta.PolicyNetworkCondition?
        public var people: Okta.AuthenticatorEnrollmentPolicyRuleConditions.People?

        public init(app: Okta.AppAndInstancePolicyRuleCondition? = nil, network: Okta.PolicyNetworkCondition? = nil, people: Okta.AuthenticatorEnrollmentPolicyRuleConditions.People? = nil) {
            self.app = app
            self.network = network
            self.people = people
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyRuleConditions.People {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var exclude: [String]?

        public init(exclude: [String]? = nil) {
            self.exclude = exclude
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyRuleConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct People: Hashable, Sendable, JSON.Coded {
        public var users: Okta.AuthenticatorEnrollmentPolicyRuleConditions.People.Users?

        public init(users: Okta.AuthenticatorEnrollmentPolicyRuleConditions.People.Users? = nil) {
            self.users = users
        }
    }
}
