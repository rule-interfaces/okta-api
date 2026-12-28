public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlEndpoints: Hashable, Sendable, JSON.Coded {
        public var acs: Okta.SamlAcsEndpoint?
        public var slo: Okta.SamlSloEndpoint?
        public var sso: Okta.SamlSsoEndpoint?

        public init(acs: Okta.SamlAcsEndpoint? = nil, slo: Okta.SamlSloEndpoint? = nil, sso: Okta.SamlSsoEndpoint? = nil) {
            self.acs = acs
            self.slo = slo
            self.sso = sso
        }
    }
}
