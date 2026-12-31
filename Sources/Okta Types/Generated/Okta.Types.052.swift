import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamRoles: Hashable, Sendable, JSON.Coded {
        public var roles: [Okta.IamRole]?
        @Named("_links")
        public var links: Okta.LinksNext?

        public init(roles: [Okta.IamRole]? = nil, links: Okta.LinksNext? = nil) {
            self.roles = roles
            self.links = links
        }
    }
}
