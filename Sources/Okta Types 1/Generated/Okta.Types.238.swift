public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleGovernanceResource: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var resource: String?

        public init(label: String? = nil, resource: String? = nil) {
            self.label = label
            self.resource = resource
        }
    }
}
