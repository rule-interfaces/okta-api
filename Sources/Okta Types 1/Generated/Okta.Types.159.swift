public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCertificateMetadata: Hashable, Sendable, JSON.Coded {
        public var expiration: String?
        public var fingerprint: String?
        public var subject: String?

        public init(expiration: String? = nil, fingerprint: String? = nil, subject: String? = nil) {
            self.expiration = expiration
            self.fingerprint = fingerprint
            self.subject = subject
        }
    }
}
