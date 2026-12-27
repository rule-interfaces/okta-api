public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderApplicationUser: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: [String: JSON]?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.IdentityProviderApplicationUser.Links?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalId: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: [String: JSON]? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.IdentityProviderApplicationUser.Links? = nil
        ) {
            self.created = created
            self.externalId = externalId
            self.id = id
            self.lastUpdated = lastUpdated
            self.profile = profile
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.IdentityProviderApplicationUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var next: Okta.HrefObjectNextLink?
        public var idp: Okta.HrefObject?
        public var user: Okta.HrefObject?
        @Rest
        public var additional: [String: JSON]

        public init(self _self: Okta.HrefObjectSelfLink? = nil, next: Okta.HrefObjectNextLink? = nil, idp: Okta.HrefObject? = nil, user: Okta.HrefObject? = nil, additional: [String: JSON] = [:]) {
            self.`self` = _self
            self.next = next
            self.idp = idp
            self.user = user
            self.additional = additional
        }
    }
}
