public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLinkedEnrollmentEmbedded: Hashable, Sendable, JSON.Coded {
        @Named("lastAuthenticatedOn")
        public var lastAuthenticatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lastAuthenticatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lastAuthenticatedOn = lastAuthenticatedOn
        }
    }
}
