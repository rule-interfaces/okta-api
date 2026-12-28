public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMethodObject: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var id: String?
        public var method: String?

        public init(key: String, id: String? = nil, method: String? = nil) {
            self.key = key
            self.id = id
            self.method = method
        }
    }
}
