import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSetBindings: Hashable, Sendable, JSON.Coded {
        public var roles: [Okta.ResourceSetBindingRole]?
        @Named("_links")
        public var links: Okta.ResourceSetBindings.Links?

        public init(roles: [Okta.ResourceSetBindingRole]? = nil, links: Okta.ResourceSetBindings.Links? = nil) {
            self.roles = roles
            self.links = links
        }
    }
}

extension Okta.ResourceSetBindings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var next: Okta.HrefObject?
        @Named("resource-set")
        public var resourceSet: Okta.HrefObjectResourceSetLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, next: Okta.HrefObject? = nil, resourceSet: Okta.HrefObjectResourceSetLink? = nil) {
            self.`self` = _self
            self.next = next
            self.resourceSet = resourceSet
        }
    }
}
