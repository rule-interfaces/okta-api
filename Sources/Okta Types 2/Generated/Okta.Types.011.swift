public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationGroupAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Int64?
        public var profile: JSON?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.ApplicationGroupAssignment.Links?

        public init(
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Int64? = nil,
            profile: JSON? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.ApplicationGroupAssignment.Links? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.priority = priority
            self.profile = profile
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.ApplicationGroupAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var app: Okta.HrefObjectAppLink?
        public var group: Okta.HrefObjectGroupLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, app: Okta.HrefObjectAppLink? = nil, group: Okta.HrefObjectGroupLink? = nil) {
            self.`self` = _self
            self.app = app
            self.group = group
        }
    }
}
