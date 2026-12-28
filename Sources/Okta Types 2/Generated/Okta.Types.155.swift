public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksSelfAndFullUsersLifecycle: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var activate: Okta.HrefObjectActivateLink?
        public var deactivate: Okta.HrefObjectDeactivateLink?
        public var suspend: Okta.HrefObjectSuspendLink?
        public var unsuspend: Okta.HrefObjectUnsuspendLink?
        public var users: Okta.HrefObject?

        public init(
            self _self: Okta.HrefObjectSelfLink? = nil,
            activate: Okta.HrefObjectActivateLink? = nil,
            deactivate: Okta.HrefObjectDeactivateLink? = nil,
            suspend: Okta.HrefObjectSuspendLink? = nil,
            unsuspend: Okta.HrefObjectUnsuspendLink? = nil,
            users: Okta.HrefObject? = nil
        ) {
            self.`self` = _self
            self.activate = activate
            self.deactivate = deactivate
            self.suspend = suspend
            self.unsuspend = unsuspend
            self.users = users
        }
    }
}
