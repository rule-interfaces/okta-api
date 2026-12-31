public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleTarget: Hashable, Sendable, JSON.Coded {
        @Named("assignmentType")
        public var assignmentType: String?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orn: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(assignmentType: String? = nil, expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, orn: String? = nil, links: Okta.LinksSelf? = nil) {
            self.assignmentType = assignmentType
            self.expiration = expiration
            self.orn = orn
            self.links = links
        }
    }
}
