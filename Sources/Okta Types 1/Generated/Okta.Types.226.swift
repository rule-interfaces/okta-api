public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorProfileTacResponsePost: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("multiUse")
        public var multiUse: Bool?
        public var tac: String?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, multiUse: Bool? = nil, tac: String? = nil) {
            self.expiresAt = expiresAt
            self.multiUse = multiUse
            self.tac = tac
        }
    }
}
