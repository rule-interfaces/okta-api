import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailPreview: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var subject: String?
        @Named("_links")
        public var links: Okta.EmailPreview.Links?

        public init(body: String? = nil, subject: String? = nil, links: Okta.EmailPreview.Links? = nil) {
            self.body = body
            self.subject = subject
            self.links = links
        }
    }
}

extension Okta.EmailPreview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        @Named("contentSource")
        public var contentSource: Okta.HrefObject?
        public var template: Okta.HrefObject?
        public var test: Okta.HrefObject?
        @Named("defaultContent")
        public var defaultContent: Okta.HrefObject?

        public init(
            self _self: Okta.HrefObjectSelfLink? = nil,
            contentSource: Okta.HrefObject? = nil,
            template: Okta.HrefObject? = nil,
            test: Okta.HrefObject? = nil,
            defaultContent: Okta.HrefObject? = nil
        ) {
            self.`self` = _self
            self.contentSource = contentSource
            self.template = template
            self.test = test
            self.defaultContent = defaultContent
        }
    }
}
