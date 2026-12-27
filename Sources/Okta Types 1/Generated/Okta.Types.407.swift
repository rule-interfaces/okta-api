import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMethodChain: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethods")
        public var authenticationMethods: [Okta.AuthenticationMethod]?
        public var next: [JSON]?
        @Named("reauthenticateIn")
        public var reauthenticateIn: String?

        public init(authenticationMethods: [Okta.AuthenticationMethod]? = nil, next: [JSON]? = nil, reauthenticateIn: String? = nil) {
            self.authenticationMethods = authenticationMethods
            self.next = next
            self.reauthenticateIn = reauthenticateIn
        }
    }
}
