import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyMapping: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("_links")
        public var links: Okta.PolicyMapping.Links?

        public init(id: String? = nil, links: Okta.PolicyMapping.Links? = nil) {
            self.id = id
            self.links = links
        }
    }
}

extension Okta.PolicyMapping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var application: Okta.HrefObject?
        public var policy: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, application: Okta.HrefObject? = nil, policy: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.application = application
            self.policy = policy
        }
    }
}
