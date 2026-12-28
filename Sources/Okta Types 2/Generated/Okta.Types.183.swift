public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksAerialConsentRevoked: Hashable, Sendable, JSON.Coded {
        public var grant: Okta.HrefObjectGrantAerialConsent?

        public init(grant: Okta.HrefObjectGrantAerialConsent? = nil) {
            self.grant = grant
        }
    }
}
