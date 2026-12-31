import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSetBindingRole: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("_links")
        public var links: Okta.ResourceSetBindingRole.Links?

        public init(id: String? = nil, links: Okta.ResourceSetBindingRole.Links? = nil) {
            self.id = id
            self.links = links
        }
    }
}

extension Okta.ResourceSetBindingRole {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var members: Okta.HrefObjectMembersLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, members: Okta.HrefObjectMembersLink? = nil) {
            self.`self` = _self
            self.members = members
        }
    }
}
