import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSchema: Hashable, Sendable, JSON.Coded {
        @Named("$schema")
        public var schema: String?
        @Named("errorMessage")
        public var errorMessage: JSON?
        public var id: String?
        @Named("oneOf")
        public var oneOf: [Okta.UserSchemaAttributeEnum]?
        public var pattern: String?
        public var properties: JSON?
        public var required: [String]?
        public var title: String?
        public var type: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            schema: String? = nil,
            errorMessage: JSON? = nil,
            id: String? = nil,
            oneOf: [Okta.UserSchemaAttributeEnum]? = nil,
            pattern: String? = nil,
            properties: JSON? = nil,
            required: [String]? = nil,
            title: String? = nil,
            type: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.schema = schema
            self.errorMessage = errorMessage
            self.id = id
            self.oneOf = oneOf
            self.pattern = pattern
            self.properties = properties
            self.required = required
            self.title = title
            self.type = type
            self.links = links
        }
    }
}
