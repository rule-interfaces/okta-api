import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleGovernanceResources: Hashable, Sendable, JSON.Coded {
        public var resources: [Okta.RoleGovernanceResource]?
        @Named("_links")
        public var links: Okta.RoleGovernanceResources.Links?

        public init(resources: [Okta.RoleGovernanceResource]? = nil, links: Okta.RoleGovernanceResources.Links? = nil) {
            self.resources = resources
            self.links = links
        }
    }
}

extension Okta.RoleGovernanceResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var next: Okta.HrefObjectNextLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, next: Okta.HrefObjectNextLink? = nil) {
            self.`self` = _self
            self.next = next
        }
    }
}
