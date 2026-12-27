public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtlsCredentials: Hashable, Sendable, JSON.Coded {
        public var trust: Okta.MtlsTrustCredentials?

        public init(trust: Okta.MtlsTrustCredentials? = nil) {
            self.trust = trust
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtlsEndpoints: Hashable, Sendable, JSON.Coded {
        public var sso: Okta.MtlsSsoEndpoint?

        public init(sso: Okta.MtlsSsoEndpoint? = nil) {
            self.sso = sso
        }
    }
}
