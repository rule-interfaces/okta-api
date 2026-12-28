public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyAccountLinkFilter: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.PolicyAccountLinkFilterGroups?
        public var users: Okta.PolicyAccountLinkFilterUsers?

        public init(groups: Okta.PolicyAccountLinkFilterGroups? = nil, users: Okta.PolicyAccountLinkFilterUsers? = nil) {
            self.groups = groups
            self.users = users
        }
    }
}
