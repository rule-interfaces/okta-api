public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageRoot: Hashable, Sendable, JSON.Coded {
        @Named("_embedded")
        public var embedded: Okta.PageRoot.Embedded?
        @Named("_links")
        public var links: Okta.PageRoot.Links?

        public init(embedded: Okta.PageRoot.Embedded? = nil, links: Okta.PageRoot.Links? = nil) {
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.PageRoot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var `default`: Okta.CustomizablePage?
        public var customized: Okta.CustomizablePage?
        @Named("customizedUrl")
        public var customizedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var preview: Okta.CustomizablePage?
        @Named("previewUrl")
        public var previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            default: Okta.CustomizablePage? = nil,
            customized: Okta.CustomizablePage? = nil,
            customizedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            preview: Okta.CustomizablePage? = nil,
            previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.`default` = `default`
            self.customized = customized
            self.customizedUrl = customizedUrl
            self.preview = preview
            self.previewUrl = previewUrl
        }
    }
}

extension Okta.PageRoot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var `default`: Okta.HrefObject?
        public var customized: Okta.HrefObject?
        public var preview: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, default: Okta.HrefObject? = nil, customized: Okta.HrefObject? = nil, preview: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.`default` = `default`
            self.customized = customized
            self.preview = preview
        }
    }
}
