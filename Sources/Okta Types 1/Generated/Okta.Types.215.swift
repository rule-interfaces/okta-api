import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyConditions: Hashable, Sendable, JSON.Coded {
        @Named("authProvider")
        public var authProvider: Okta.PasswordPolicyAuthenticationProviderCondition?
        public var people: Okta.PasswordPolicyConditions.People?

        public init(authProvider: Okta.PasswordPolicyAuthenticationProviderCondition? = nil, people: Okta.PasswordPolicyConditions.People? = nil) {
            self.authProvider = authProvider
            self.people = people
        }
    }
}

extension Okta.PasswordPolicyConditions.People {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension Okta.PasswordPolicyConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct People: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.PasswordPolicyConditions.People.Groups?

        public init(groups: Okta.PasswordPolicyConditions.People.Groups? = nil) {
            self.groups = groups
        }
    }
}
