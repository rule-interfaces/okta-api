import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceBundle: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var orn: String?
        public var status: String?
        @Named("_links")
        public var links: Okta.GovernanceBundle.Links?

        public init(description: String? = nil, id: String? = nil, name: String? = nil, orn: String? = nil, status: String? = nil, links: Okta.GovernanceBundle.Links? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.orn = orn
            self.status = status
            self.links = links
        }
    }
}

extension Okta.GovernanceBundle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var entitlements: Okta.EntitlementsLink?
        public var `self`: Okta.HrefObjectSelfLink?

        public init(entitlements: Okta.EntitlementsLink? = nil, self _self: Okta.HrefObjectSelfLink? = nil) {
            self.entitlements = entitlements
            self.`self` = _self
        }
    }
}
