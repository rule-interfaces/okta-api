import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnCredResponse: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorEnrollmentId")
        public var authenticatorEnrollmentId: String?
        @Named("credResponseJwe")
        public var credResponseJwe: String?

        public init(authenticatorEnrollmentId: String? = nil, credResponseJwe: String? = nil) {
            self.authenticatorEnrollmentId = authenticatorEnrollmentId
            self.credResponseJwe = credResponseJwe
        }
    }
}
