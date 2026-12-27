public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaPublic: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var properties: [String: Okta.UserSchemaAttribute]?
        public var required: [String]?
        public var type: String?

        public init(id: String? = nil, properties: [String: Okta.UserSchemaAttribute]? = nil, required: [String]? = nil, type: String? = nil) {
            self.id = id
            self.properties = properties
            self.required = required
            self.type = type
        }
    }
}
