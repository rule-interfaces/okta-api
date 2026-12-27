import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaPropertiesProfileItem: Hashable, Sendable, JSON.Coded {
        @Named("$ref")
        public var ref: String?

        public init(ref: String? = nil) {
            self.ref = ref
        }
    }
}
