import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDefaultContent: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var subject: String
        @Named("_links")
        public var links: Okta.EmailDefaultContent.Links?

        public init(body: String, subject: String, links: Okta.EmailDefaultContent.Links? = nil) {
            self.body = body
            self.subject = subject
            self.links = links
        }
    }
}

extension Okta.EmailDefaultContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var template: Okta.HrefObject?
        public var preview: Okta.HrefObject?
        public var test: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, template: Okta.HrefObject? = nil, preview: Okta.HrefObject? = nil, test: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.template = template
            self.preview = preview
            self.test = test
        }
    }
}
