import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksCustomRoleResponse: Hashable, Sendable, JSON.Coded {
        public var assignee: Okta.HrefObjectAssigneeLink?
        public var member: Okta.HrefObjectMemberLink?
        public var permissions: Okta.HrefObjectPermissionsLink?
        @Named("resource-set")
        public var resourceSet: Okta.HrefObjectResourceSetLink?
        public var role: Okta.HrefObjectRoleLink?

        public init(
            assignee: Okta.HrefObjectAssigneeLink? = nil,
            member: Okta.HrefObjectMemberLink? = nil,
            permissions: Okta.HrefObjectPermissionsLink? = nil,
            resourceSet: Okta.HrefObjectResourceSetLink? = nil,
            role: Okta.HrefObjectRoleLink? = nil
        ) {
            self.assignee = assignee
            self.member = member
            self.permissions = permissions
            self.resourceSet = resourceSet
            self.role = role
        }
    }
}
