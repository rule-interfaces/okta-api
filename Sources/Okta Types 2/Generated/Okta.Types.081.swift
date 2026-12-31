import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BundleEntitlementsResponse: Hashable, Sendable, JSON.Coded {
        public var entitlements: [Okta.BundleEntitlement]?
        @Named("_links")
        public var links: Okta.BundleEntitlementsResponse.Links?

        public init(entitlements: [Okta.BundleEntitlement]? = nil, links: Okta.BundleEntitlementsResponse.Links? = nil) {
            self.entitlements = entitlements
            self.links = links
        }
    }
}

extension Okta.BundleEntitlementsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var next: Okta.HrefObjectNextLink?
        public var bundle: Okta.BundleLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, next: Okta.HrefObjectNextLink? = nil, bundle: Okta.BundleLink? = nil) {
            self.`self` = _self
            self.next = next
            self.bundle = bundle
        }
    }
}
