public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WindowsOSAccountProfile: Hashable, Sendable, JSON.Coded {
        @Named("directoryJoinStatus")
        public var directoryJoinStatus: String?
        @Named("downLevelUsername")
        public var downLevelUsername: String?
        @Named("fullName")
        public var fullName: String?
        @Named("GUID")
        public var guid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("qualifiedUsername")
        public var qualifiedUsername: String?
        @Named("securityId")
        public var securityId: String?
        public var type: String?
        public var upn: String?

        public init(
            directoryJoinStatus: String? = nil,
            downLevelUsername: String? = nil,
            fullName: String? = nil,
            guid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            qualifiedUsername: String? = nil,
            securityId: String? = nil,
            type: String? = nil,
            upn: String? = nil
        ) {
            self.directoryJoinStatus = directoryJoinStatus
            self.downLevelUsername = downLevelUsername
            self.fullName = fullName
            self.guid = guid
            self.qualifiedUsername = qualifiedUsername
            self.securityId = securityId
            self.type = type
            self.upn = upn
        }
    }
}
