public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdPKeyCredential: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var e: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kid: String?
        public var kty: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var n: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            e: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kid: String? = nil,
            kty: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            n: String? = nil,
            use: String? = nil,
            x5c: [String]? = nil,
            x5tS256: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.created = created
            self.e = e
            self.expiresAt = expiresAt
            self.kid = kid
            self.kty = kty
            self.lastUpdated = lastUpdated
            self.n = n
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
            self.additional = additional
        }
    }
}
