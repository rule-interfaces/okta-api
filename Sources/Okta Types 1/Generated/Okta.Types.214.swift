public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaSignOnPolicyConditions: Hashable, Sendable, JSON.Coded {
        public var people: Okta.OktaSignOnPolicyConditions.People?

        public init(people: Okta.OktaSignOnPolicyConditions.People? = nil) {
            self.people = people
        }
    }
}

extension Okta.OktaSignOnPolicyConditions.People {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension Okta.OktaSignOnPolicyConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct People: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.OktaSignOnPolicyConditions.People.Groups?

        public init(groups: Okta.OktaSignOnPolicyConditions.People.Groups? = nil) {
            self.groups = groups
        }
    }
}
