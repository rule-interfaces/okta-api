public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceSet: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var label: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.ResourceSet.Links?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            label: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.ResourceSet.Links? = nil
        ) {
            self.created = created
            self.description = description
            self.id = id
            self.label = label
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.ResourceSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var resources: Okta.HrefObjectResourceSetResourcesLink?
        public var bindings: Okta.HrefObjectBindingsLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, resources: Okta.HrefObjectResourceSetResourcesLink? = nil, bindings: Okta.HrefObjectBindingsLink? = nil) {
            self.`self` = _self
            self.resources = resources
            self.bindings = bindings
        }
    }
}
