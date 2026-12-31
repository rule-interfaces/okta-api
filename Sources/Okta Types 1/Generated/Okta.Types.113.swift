import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningConnectionTokenRequestProfile: Hashable, Sendable, JSON.Coded {
        @Named("authScheme")
        public let authScheme: Okta.ProvisioningConnectionTokenRequestProfile.AuthScheme
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
            self.authScheme = .token
        }

        private init(authScheme: Okta.ProvisioningConnectionTokenRequestProfile.AuthScheme, token: String?) {
            self.authScheme = authScheme
            self.token = token
        }
    }
}

extension Okta.ProvisioningConnectionTokenRequestProfile.AuthScheme {
    public var description: String { rawValue }
}

extension Okta.ProvisioningConnectionTokenRequestProfile {
    public enum AuthScheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case token = "TOKEN"
    }
}
