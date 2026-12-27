import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthServerLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var claims: Okta.HrefObject?
        public var deactivate: Okta.HrefObjectDeactivateLink?
        public var metadata: [Okta.HrefObject]?
        public var policies: Okta.HrefObject?
        @Named("rotateKey")
        public var rotateKey: Okta.HrefObject?
        public var scopes: Okta.HrefObject?

        public init(
            self _self: Okta.HrefObjectSelfLink? = nil,
            claims: Okta.HrefObject? = nil,
            deactivate: Okta.HrefObjectDeactivateLink? = nil,
            metadata: [Okta.HrefObject]? = nil,
            policies: Okta.HrefObject? = nil,
            rotateKey: Okta.HrefObject? = nil,
            scopes: Okta.HrefObject? = nil
        ) {
            self.`self` = _self
            self.claims = claims
            self.deactivate = deactivate
            self.metadata = metadata
            self.policies = policies
            self.rotateKey = rotateKey
            self.scopes = scopes
        }
    }
}
