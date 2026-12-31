import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlTrustCredentials: Hashable, Sendable, JSON.Coded {
        @Named("additionalKids")
        public var additionalKids: [String]?
        public var audience: String?
        public var issuer: String?
        public var kid: String?

        public init(additionalKids: [String]? = nil, audience: String? = nil, issuer: String? = nil, kid: String? = nil) {
            self.additionalKids = additionalKids
            self.audience = audience
            self.issuer = issuer
            self.kid = kid
        }
    }
}
