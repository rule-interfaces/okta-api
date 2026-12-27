public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaProperties: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.UserSchemaPropertiesProfile?

        public init(profile: Okta.UserSchemaPropertiesProfile? = nil) {
            self.profile = profile
        }
    }
}
