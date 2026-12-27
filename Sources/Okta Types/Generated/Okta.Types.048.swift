import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceBundlesResponse: Hashable, Sendable, JSON.Coded {
        public var bundles: [Okta.GovernanceBundle]?
        @Named("_links")
        public var links: Okta.GovernanceBundlesResponse.Links?

        public init(bundles: [Okta.GovernanceBundle]? = nil, links: Okta.GovernanceBundlesResponse.Links? = nil) {
            self.bundles = bundles
            self.links = links
        }
    }
}

extension Okta.GovernanceBundlesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var next: Okta.HrefObjectNextLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, next: Okta.HrefObjectNextLink? = nil) {
            self.`self` = _self
            self.next = next
        }
    }
}
