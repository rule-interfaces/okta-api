public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permission: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.PermissionConditions?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var label: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.Permission.Links?

        public init(
            conditions: Okta.PermissionConditions? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            label: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.Permission.Links? = nil
        ) {
            self.conditions = conditions
            self.created = created
            self.label = label
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var role: Okta.HrefObjectRoleLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, role: Okta.HrefObjectRoleLink? = nil) {
            self.`self` = _self
            self.role = role
        }
    }
}
