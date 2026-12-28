public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlCredentials: Hashable, Sendable, JSON.Coded {
        public var signing: Okta.SamlSigningCredentials?
        public var trust: Okta.SamlTrustCredentials?

        public init(signing: Okta.SamlSigningCredentials? = nil, trust: Okta.SamlTrustCredentials? = nil) {
            self.signing = signing
            self.trust = trust
        }
    }
}
