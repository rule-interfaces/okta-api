import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorMethodConstraint: Hashable, Sendable, JSON.Coded {
        @Named("allowedAuthenticators")
        public var allowedAuthenticators: [Okta.AuthenticatorIdentity]?
        public var method: String?

        public init(allowedAuthenticators: [Okta.AuthenticatorIdentity]? = nil, method: String? = nil) {
            self.allowedAuthenticators = allowedAuthenticators
            self.method = method
        }
    }
}
