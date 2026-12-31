public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyPeopleCondition: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.GroupCondition?
        public var users: Okta.UserCondition?

        public init(groups: Okta.GroupCondition? = nil, users: Okta.UserCondition? = nil) {
            self.groups = groups
            self.users = users
        }
    }
}
