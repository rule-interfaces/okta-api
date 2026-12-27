import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorTokenHOTPProfile: Hashable, Sendable, JSON.Coded {
        @Named("sharedSecret")
        public var sharedSecret: String?

        public init(sharedSecret: String? = nil) {
            self.sharedSecret = sharedSecret
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorWebProfile: Hashable, Sendable, JSON.Coded {
        @Named("credentialId")
        public var credentialId: String?

        public init(credentialId: String? = nil) {
            self.credentialId = credentialId
        }
    }
}
