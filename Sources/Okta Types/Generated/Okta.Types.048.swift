import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSetBindingMembers: Hashable, Sendable, JSON.Coded {
        public var members: [Okta.ResourceSetBindingMember]?
        @Named("_links")
        public var links: Okta.ResourceSetBindingMembers.Links?

        public init(members: [Okta.ResourceSetBindingMember]? = nil, links: Okta.ResourceSetBindingMembers.Links? = nil) {
            self.members = members
            self.links = links
        }
    }
}

extension Okta.ResourceSetBindingMembers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var next: Okta.HrefObject?
        public var binding: Okta.HrefObjectBindingLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, next: Okta.HrefObject? = nil, binding: Okta.HrefObjectBindingLink? = nil) {
            self.`self` = _self
            self.next = next
            self.binding = binding
        }
    }
}
