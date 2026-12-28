public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupSchemaDefinitions: Hashable, Sendable, JSON.Coded {
        public var base: Okta.GroupSchemaBase?
        public var custom: Okta.GroupSchemaCustom?

        @inline(never)
        public init(base: Okta.GroupSchemaBase? = nil, custom: Okta.GroupSchemaCustom? = nil) {
            self.base = base
            self.custom = custom
        }
    }
}
