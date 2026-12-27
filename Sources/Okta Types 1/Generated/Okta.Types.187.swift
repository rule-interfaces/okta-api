public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshToken: Hashable, Sendable, JSON.Coded {
        public var jti: String?

        public init(jti: String? = nil) {
            self.jti = jti
        }
    }
}
