import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSetBindingEditResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Okta.ResourceSetBindingEditResponse.Links?

        public init(links: Okta.ResourceSetBindingEditResponse.Links? = nil) {
            self.links = links
        }
    }
}

extension Okta.ResourceSetBindingEditResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        @Named("resource-set")
        public var resourceSet: Okta.HrefObjectResourceSetLink?
        public var bindings: Okta.HrefObjectBindingsLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, resourceSet: Okta.HrefObjectResourceSetLink? = nil, bindings: Okta.HrefObjectBindingsLink? = nil) {
            self.`self` = _self
            self.resourceSet = resourceSet
            self.bindings = bindings
        }
    }
}
