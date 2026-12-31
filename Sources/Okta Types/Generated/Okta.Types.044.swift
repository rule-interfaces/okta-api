import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleAssignedUsers: Hashable, Sendable, JSON.Coded {
        public var value: [Okta.RoleAssignedUser]?
        @Named("_links")
        public var links: Okta.LinksNextForRoleAssignments?

        public init(value: [Okta.RoleAssignedUser]? = nil, links: Okta.LinksNextForRoleAssignments? = nil) {
            self.value = value
            self.links = links
        }
    }
}
