public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorEnrollmentLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var user: Okta.HrefObject?
        public var authenticator: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, user: Okta.HrefObject? = nil, authenticator: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.user = user
            self.authenticator = authenticator
        }
    }
}
