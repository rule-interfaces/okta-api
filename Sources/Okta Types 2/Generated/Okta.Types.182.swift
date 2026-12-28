public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksAerialConsentGranted: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var revoke: Okta.HrefObjectRevokeAerialConsent?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, revoke: Okta.HrefObjectRevokeAerialConsent? = nil) {
            self.`self` = _self
            self.revoke = revoke
        }
    }
}
