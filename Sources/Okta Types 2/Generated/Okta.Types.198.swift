public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIServiceIntegrationLinks: Hashable, Sendable, JSON.Coded {
        public var client: Okta.HrefObjectClientLink?
        public var logo: Okta.HrefObjectLogoLink?
        public var `self`: Okta.HrefObjectSelfLink?

        public init(client: Okta.HrefObjectClientLink? = nil, logo: Okta.HrefObjectLogoLink? = nil, self _self: Okta.HrefObjectSelfLink? = nil) {
            self.client = client
            self.logo = logo
            self.`self` = _self
        }
    }
}
