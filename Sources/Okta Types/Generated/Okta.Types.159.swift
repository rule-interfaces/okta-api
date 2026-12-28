public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupSchemaBaseProperties: Hashable, Sendable, JSON.Coded {
        public var description: Okta.GroupSchemaAttribute?
        public var name: Okta.GroupSchemaAttribute?

        public init(description: Okta.GroupSchemaAttribute? = nil, name: Okta.GroupSchemaAttribute? = nil) {
            self.description = description
            self.name = name
        }
    }
}
