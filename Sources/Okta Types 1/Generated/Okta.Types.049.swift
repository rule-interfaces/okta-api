public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailedHookKeyInstance: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("isUsed")
        public var isUsed: String?
        @Named("keyId")
        public var keyId: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("_embedded")
        public var embedded: Okta.Embedded?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            isUsed: String? = nil,
            keyId: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            embedded: Okta.Embedded? = nil
        ) {
            self.created = created
            self.id = id
            self.isUsed = isUsed
            self.keyId = keyId
            self.lastUpdated = lastUpdated
            self.name = name
            self.embedded = embedded
        }
    }
}
