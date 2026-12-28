import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupSchema: Hashable, Sendable, JSON.Coded {
        @Named("$schema")
        public var schema: String?
        public var created: String?
        public var definitions: Okta.GroupSchemaDefinitions?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var name: String?
        public var properties: Okta.UserSchemaProperties?
        public var title: String?
        public var type: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        @inline(never)
        public init(
            schema: String? = nil,
            created: String? = nil,
            definitions: Okta.GroupSchemaDefinitions? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: String? = nil,
            name: String? = nil,
            properties: Okta.UserSchemaProperties? = nil,
            title: String? = nil,
            type: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.schema = schema
            self.created = created
            self.definitions = definitions
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.properties = properties
            self.title = title
            self.type = type
            self.links = links
        }
    }
}
