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
    public struct Realm: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.RealmProfile?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.RealmProfile? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.created = created
            self.id = id
            self.isDefault = isDefault
            self.lastUpdated = lastUpdated
            self.profile = profile
            self.links = links
        }
    }
}
