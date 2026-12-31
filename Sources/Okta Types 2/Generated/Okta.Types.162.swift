import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementValue: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var value: String?
        @Named("_links")
        public var links: Okta.EntitlementValue.Links?

        public init(id: String? = nil, name: String? = nil, value: String? = nil, links: Okta.EntitlementValue.Links? = nil) {
            self.id = id
            self.name = name
            self.value = value
            self.links = links
        }
    }
}

extension Okta.EntitlementValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var group: Okta.HrefObjectGroupLink?
        public var app: Okta.HrefObjectAppLink?
        @Named("resource-set")
        public var resourceSet: Okta.HrefObjectResourceSetLink?

        public init(group: Okta.HrefObjectGroupLink? = nil, app: Okta.HrefObjectAppLink? = nil, resourceSet: Okta.HrefObjectResourceSetLink? = nil) {
            self.group = group
            self.app = app
            self.resourceSet = resourceSet
        }
    }
}
