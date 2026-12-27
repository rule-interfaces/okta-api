public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSetResource: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.ResourceConditions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orn: String?
        @Named("_links")
        public var links: Okta.ResourceSetResource.Links?

        public init(
            conditions: Okta.ResourceConditions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orn: String? = nil,
            links: Okta.ResourceSetResource.Links? = nil
        ) {
            self.conditions = conditions
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.orn = orn
            self.links = links
        }
    }
}

extension Okta.ResourceSetResource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?
        public var resource: Okta.HrefObject?
        public var groups: Okta.HrefObject?
        public var users: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil, resource: Okta.HrefObject? = nil, groups: Okta.HrefObject? = nil, users: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.resource = resource
            self.groups = groups
            self.users = users
        }
    }
}
