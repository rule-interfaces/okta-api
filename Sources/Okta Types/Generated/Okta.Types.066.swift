public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaDefinitions: Hashable, Sendable, JSON.Coded {
        public var base: Okta.UserSchemaBase?
        public var custom: Okta.UserSchemaPublic?

        public init(base: Okta.UserSchemaBase? = nil, custom: Okta.UserSchemaPublic? = nil) {
            self.base = base
            self.custom = custom
        }
    }
}
