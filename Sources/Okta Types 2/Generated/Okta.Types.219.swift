import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaAttributeItems: Hashable, Sendable, JSON.Coded {
        public var `enum`: [String]?
        @Named("oneOf")
        public var oneOf: [Okta.UserSchemaAttributeEnum]?
        public var type: String?

        public init(enum: [String]? = nil, oneOf: [Okta.UserSchemaAttributeEnum]? = nil, type: String? = nil) {
            self.`enum` = `enum`
            self.oneOf = oneOf
            self.type = type
        }
    }
}
