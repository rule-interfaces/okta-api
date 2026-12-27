public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ByDateTimeAuthenticatorGracePeriodExpiry: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var expiry: String?

        public init(type: String? = nil, expiry: String? = nil) {
            self.type = type
            self.expiry = expiry
        }
    }
}
