public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlResponseAlgorithm: Hashable, Sendable, JSON.Coded {
        public var signature: Okta.SamlResponseSignatureAlgorithm?

        public init(signature: Okta.SamlResponseSignatureAlgorithm? = nil) {
            self.signature = signature
        }
    }
}
