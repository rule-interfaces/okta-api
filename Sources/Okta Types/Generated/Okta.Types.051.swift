import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSets: Hashable, Sendable, JSON.Coded {
        @Named("resource-sets")
        public var resourceSets: [Okta.ResourceSet]?
        @Named("_links")
        public var links: Okta.LinksNext?

        public init(resourceSets: [Okta.ResourceSet]? = nil, links: Okta.LinksNext? = nil) {
            self.resourceSets = resourceSets
            self.links = links
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [Okta.Permission]?

        public init(permissions: [Okta.Permission]? = nil) {
            self.permissions = permissions
        }
    }
}
