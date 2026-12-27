public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var activate: Okta.HrefObjectActivateLink?
        public var deactivate: Okta.HrefObjectDeactivateLink?
        public var methods: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, activate: Okta.HrefObjectActivateLink? = nil, deactivate: Okta.HrefObjectDeactivateLink? = nil, methods: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.activate = activate
            self.deactivate = deactivate
            self.methods = methods
        }
    }
}
