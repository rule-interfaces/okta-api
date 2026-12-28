public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordDictionaryCommon: Hashable, Sendable, JSON.Coded {
        public var exclude: Bool?

        public init(exclude: Bool? = nil) {
            self.exclude = exclude
        }
    }
}
