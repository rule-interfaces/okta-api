import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorTokenProfile: Hashable, Sendable, JSON.Coded {
        @Named("credentialId")
        public var credentialId: String?

        public init(credentialId: String? = nil) {
            self.credentialId = credentialId
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorU2FProfile: Hashable, Sendable, JSON.Coded {
        @Named("credentialId")
        public var credentialId: String?

        public init(credentialId: String? = nil) {
            self.credentialId = credentialId
        }
    }
}
