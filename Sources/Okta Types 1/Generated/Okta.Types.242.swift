import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnCredRequest: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorEnrollmentId")
        public var authenticatorEnrollmentId: String?
        @Named("credRequestJwe")
        public var credRequestJwe: String?
        @Named("keyId")
        public var keyId: String?

        public init(authenticatorEnrollmentId: String? = nil, credRequestJwe: String? = nil, keyId: String? = nil) {
            self.authenticatorEnrollmentId = authenticatorEnrollmentId
            self.credRequestJwe = credRequestJwe
            self.keyId = keyId
        }
    }
}
