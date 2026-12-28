public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlAlgorithms: Hashable, Sendable, JSON.Coded {
        public var request: Okta.SamlRequestAlgorithm?
        public var response: Okta.SamlResponseAlgorithm?

        public init(request: Okta.SamlRequestAlgorithm? = nil, response: Okta.SamlResponseAlgorithm? = nil) {
            self.request = request
            self.response = response
        }
    }
}
