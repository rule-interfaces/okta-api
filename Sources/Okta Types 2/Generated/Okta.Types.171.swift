public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var activate: Okta.HrefObject?
        public var deactivate: Okta.HrefObject?
        public var delete: Okta.HrefObject?
        public var execute: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, activate: Okta.HrefObject? = nil, deactivate: Okta.HrefObject? = nil, delete: Okta.HrefObject? = nil, execute: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.activate = activate
            self.deactivate = deactivate
            self.delete = delete
            self.execute = execute
        }
    }
}
