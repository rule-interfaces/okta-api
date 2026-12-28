public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksSelfAndRoles: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var roles: Okta.HrefObjectRoleLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, roles: Okta.HrefObjectRoleLink? = nil) {
            self.`self` = _self
            self.roles = roles
        }
    }
}
