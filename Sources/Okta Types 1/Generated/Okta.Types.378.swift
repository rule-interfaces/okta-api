public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaAttributePermission: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var principal: String?

        public init(action: String? = nil, principal: String? = nil) {
            self.action = action
            self.principal = principal
        }
    }
}
