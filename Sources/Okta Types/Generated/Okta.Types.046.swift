import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("entitlementValues")
        public var entitlementValues: [Okta.EntitlementValue]?
        @Named("_links")
        public var links: Okta.EntitlementValuesResponse.Links?

        public init(entitlementValues: [Okta.EntitlementValue]? = nil, links: Okta.EntitlementValuesResponse.Links? = nil) {
            self.entitlementValues = entitlementValues
            self.links = links
        }
    }
}

extension Okta.EntitlementValuesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var bundle: Okta.BundleLink?
        public var entitlements: Okta.EntitlementsLink?
        public var next: Okta.HrefObjectNextLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, bundle: Okta.BundleLink? = nil, entitlements: Okta.EntitlementsLink? = nil, next: Okta.HrefObjectNextLink? = nil) {
            self.`self` = _self
            self.bundle = bundle
            self.entitlements = entitlements
            self.next = next
        }
    }
}
