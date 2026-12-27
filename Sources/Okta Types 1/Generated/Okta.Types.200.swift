public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaAttributeEnum: Hashable, Sendable, JSON.Coded {
        public var const: String?
        public var title: String?

        public init(const: String? = nil, title: String? = nil) {
            self.const = const
            self.title = title
        }
    }
}
