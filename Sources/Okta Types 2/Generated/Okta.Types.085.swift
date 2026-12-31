import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSetBindingResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("_links")
        public var links: Okta.ResourceSetBindingResponse.Links?

        public init(id: String? = nil, links: Okta.ResourceSetBindingResponse.Links? = nil) {
            self.id = id
            self.links = links
        }
    }
}

extension Okta.ResourceSetBindingResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        @Named("resource-set")
        public var resourceSet: Okta.HrefObjectResourceSetLink?
        public var members: Okta.HrefObjectMembersLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, resourceSet: Okta.HrefObjectResourceSetLink? = nil, members: Okta.HrefObjectMembersLink? = nil) {
            self.`self` = _self
            self.resourceSet = resourceSet
            self.members = members
        }
    }
}
