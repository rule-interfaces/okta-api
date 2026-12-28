import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaPropertiesProfile: Hashable, Sendable, JSON.Coded {
        @Named("allOf")
        public var allOf: [Okta.UserSchemaPropertiesProfileItem]?

        public init(allOf: [Okta.UserSchemaPropertiesProfileItem]? = nil) {
            self.allOf = allOf
        }
    }
}
