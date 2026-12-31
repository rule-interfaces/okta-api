public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupSchemaBase: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var properties: Okta.GroupSchemaBaseProperties?
        public var required: [String]?
        public var type: String?

        @inline(never)
        public init(id: String? = nil, properties: Okta.GroupSchemaBaseProperties? = nil, required: [String]? = nil, type: String? = nil) {
            self.id = id
            self.properties = properties
            self.required = required
            self.type = type
        }
    }
}
