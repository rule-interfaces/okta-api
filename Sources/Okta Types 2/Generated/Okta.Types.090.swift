public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdPCsr: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var csr: String?
        public var id: String?
        public var kty: String?
        @Named("_links")
        public var links: Okta.IdPCsr.Links?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, csr: String? = nil, id: String? = nil, kty: String? = nil, links: Okta.IdPCsr.Links? = nil) {
            self.created = created
            self.csr = csr
            self.id = id
            self.kty = kty
            self.links = links
        }
    }
}

extension Okta.IdPCsr {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var publish: Okta.HrefObject?
        @Rest
        public var additional: [String: JSON]

        public init(self _self: Okta.HrefObjectSelfLink? = nil, publish: Okta.HrefObject? = nil, additional: [String: JSON] = [:]) {
            self.`self` = _self
            self.publish = publish
            self.additional = additional
        }
    }
}
