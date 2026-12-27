public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerJsonWebKeys: Hashable, Sendable, JSON.Coded {
        public var keys: [Okta.ResourceServerJsonWebKey]?

        public init(keys: [Okta.ResourceServerJsonWebKey]? = nil) {
            self.keys = keys
        }
    }
}
