import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSetResources: Hashable, Sendable, JSON.Coded {
        public var resources: [Okta.ResourceSetResource]?
        @Named("_links")
        public var links: Okta.ResourceSetResources.Links?

        public init(resources: [Okta.ResourceSetResource]? = nil, links: Okta.ResourceSetResources.Links? = nil) {
            self.resources = resources
            self.links = links
        }
    }
}

extension Okta.ResourceSetResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var next: Okta.HrefObjectNextLink?
        @Named("resource-set")
        public var resourceSet: Okta.HrefObject?

        public init(next: Okta.HrefObjectNextLink? = nil, resourceSet: Okta.HrefObject? = nil) {
            self.next = next
            self.resourceSet = resourceSet
        }
    }
}
