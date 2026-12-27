public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcRequestAlgorithm: Hashable, Sendable, JSON.Coded {
        public var signature: Okta.OidcRequestSignatureAlgorithm?

        public init(signature: Okta.OidcRequestSignatureAlgorithm? = nil) {
            self.signature = signature
        }
    }
}
