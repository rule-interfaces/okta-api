public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OSAccountDisplayName: Hashable, Sendable, JSON.Coded {
        public var sensitive: Bool?
        public var value: String?

        public init(sensitive: Bool? = nil, value: String? = nil) {
            self.sensitive = sensitive
            self.value = value
        }
    }
}
