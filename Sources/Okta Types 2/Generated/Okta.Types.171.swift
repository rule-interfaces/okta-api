public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcAlgorithms: Hashable, Sendable, JSON.Coded {
        public var request: Okta.OidcRequestAlgorithm?

        public init(request: Okta.OidcRequestAlgorithm? = nil) {
            self.request = request
        }
    }
}
