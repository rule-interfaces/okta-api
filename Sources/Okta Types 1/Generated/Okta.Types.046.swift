import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRoleAssignmentSchema: Hashable, Sendable, JSON.Coded {
        @Named("resource-set")
        public var resourceSet: String
        public var role: String
        public let type: Okta.CustomRoleAssignmentSchema.TypeValue

        public init(resourceSet: String, role: String) {
            self.resourceSet = resourceSet
            self.role = role
            self.type = .custom
        }

        private init(resourceSet: String, role: String, type: Okta.CustomRoleAssignmentSchema.TypeValue) {
            self.resourceSet = resourceSet
            self.role = role
            self.type = type
        }
    }
}

extension Okta.CustomRoleAssignmentSchema.TypeValue {
    public var description: String { rawValue }
}

extension Okta.CustomRoleAssignmentSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom = "CUSTOM"
    }
}
