import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorWebAuthnProfile: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorName")
        public var authenticatorName: String?
        @Named("credentialId")
        public var credentialId: String?

        public init(authenticatorName: String? = nil, credentialId: String? = nil) {
            self.authenticatorName = authenticatorName
            self.credentialId = credentialId
        }
    }
}
