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
    public struct UserType: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBy")
        public var createdBy: String?
        public var `default`: Bool?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("_links")
        public var links: Okta.UserTypeLinks?

        public init(
            displayName: String,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            default: Bool? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            links: Okta.UserTypeLinks? = nil
        ) {
            self.displayName = displayName
            self.name = name
            self.created = created
            self.createdBy = createdBy
            self.`default` = `default`
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.lastUpdatedBy = lastUpdatedBy
            self.links = links
        }
    }
}
