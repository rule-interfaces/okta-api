public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var brand: Okta.HrefObject?
        public var certificate: Okta.HrefObject?
        public var verify: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, brand: Okta.HrefObject? = nil, certificate: Okta.HrefObject? = nil, verify: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.brand = brand
            self.certificate = certificate
            self.verify = verify
        }
    }
}
