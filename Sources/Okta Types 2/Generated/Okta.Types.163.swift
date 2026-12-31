import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BundleEntitlement: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var role: String?
        @Named("_links")
        public var links: Okta.BundleEntitlement.Links?

        public init(description: String? = nil, id: String? = nil, name: String? = nil, role: String? = nil, links: Okta.BundleEntitlement.Links? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.role = role
            self.links = links
        }
    }
}

extension Okta.BundleEntitlement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var values: Okta.HrefObject?

        public init(values: Okta.HrefObject? = nil) {
            self.values = values
        }
    }
}
