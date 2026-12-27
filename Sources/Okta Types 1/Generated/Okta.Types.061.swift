public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialAuthToken: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scopes: [String]?
        public var token: String?
        @Named("tokenAuthScheme")
        public var tokenAuthScheme: String?
        @Named("tokenType")
        public var tokenType: String?

        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scopes: [String]? = nil,
            token: String? = nil,
            tokenAuthScheme: String? = nil,
            tokenType: String? = nil
        ) {
            self.expiresAt = expiresAt
            self.id = id
            self.scopes = scopes
            self.token = token
            self.tokenAuthScheme = tokenAuthScheme
            self.tokenType = tokenType
        }
    }
}
