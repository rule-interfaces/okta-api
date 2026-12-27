import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleAssignedUser: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var orn: String?
        @Named("_links")
        public var links: Okta.LinksSelfAndRoles?

        public init(id: String? = nil, orn: String? = nil, links: Okta.LinksSelfAndRoles? = nil) {
            self.id = id
            self.orn = orn
            self.links = links
        }
    }
}
