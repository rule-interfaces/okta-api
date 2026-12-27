public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningConnectionOauthRequest: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.ProvisioningConnectionOauthRequestProfile

        public init(profile: Okta.ProvisioningConnectionOauthRequestProfile) {
            self.profile = profile
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Csr: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var csr: String?
        public var id: String?
        public var kty: String?
        @Named("_links")
        public var links: Okta.CSRLinks?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, csr: String? = nil, id: String? = nil, kty: String? = nil, links: Okta.CSRLinks? = nil) {
            self.created = created
            self.csr = csr
            self.id = id
            self.kty = kty
            self.links = links
        }
    }
}
