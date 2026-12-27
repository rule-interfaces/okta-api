public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamRole: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var label: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.IamRole.Links?

        public init(
            description: String,
            label: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.IamRole.Links? = nil
        ) {
            self.description = description
            self.label = label
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.IamRole {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var permissions: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, permissions: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.permissions = permissions
        }
    }
}
