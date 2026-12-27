public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MacOSAccountProfile: Hashable, Sendable, JSON.Coded {
        @Named("accountUuid")
        public var accountUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("fullName")
        public var fullName: String?
        public var type: String?
        public var username: String?

        public init(accountUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, fullName: String? = nil, type: String? = nil, username: String? = nil) {
            self.accountUuid = accountUuid
            self.fullName = fullName
            self.type = type
            self.username = username
        }
    }
}
