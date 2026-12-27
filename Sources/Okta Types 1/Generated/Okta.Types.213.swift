public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorEnrollmentPolicyConditions: Hashable, Sendable, JSON.Coded {
        public var people: Okta.AuthenticatorEnrollmentPolicyConditions.People?

        public init(people: Okta.AuthenticatorEnrollmentPolicyConditions.People? = nil) {
            self.people = people
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyConditions.People {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct People: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.AuthenticatorEnrollmentPolicyConditions.People.Groups?

        public init(groups: Okta.AuthenticatorEnrollmentPolicyConditions.People.Groups? = nil) {
            self.groups = groups
        }
    }
}
