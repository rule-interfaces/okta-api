public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailCustomization: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var subject: String
        public var language: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.EmailCustomization.Links?

        public init(
            body: String,
            subject: String,
            language: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.EmailCustomization.Links? = nil
        ) {
            self.body = body
            self.subject = subject
            self.language = language
            self.created = created
            self.id = id
            self.isDefault = isDefault
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.EmailCustomization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?
        public var template: Okta.HrefObject?
        public var preview: Okta.HrefObject?
        public var test: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil, template: Okta.HrefObject? = nil, preview: Okta.HrefObject? = nil, test: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.template = template
            self.preview = preview
            self.test = test
        }
    }
}
