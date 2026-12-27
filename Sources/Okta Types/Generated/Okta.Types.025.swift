import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailTemplateResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("_embedded")
        public var embedded: Okta.EmailTemplateResponse.Embedded?
        @Named("_links")
        public var links: Okta.EmailTemplateResponse.Links?

        public init(name: String? = nil, embedded: Okta.EmailTemplateResponse.Embedded? = nil, links: Okta.EmailTemplateResponse.Links? = nil) {
            self.name = name
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.EmailTemplateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var settings: Okta.EmailSettingsResponse?
        @Named("customizationCount")
        public var customizationCount: Int64?

        public init(settings: Okta.EmailSettingsResponse? = nil, customizationCount: Int64? = nil) {
            self.settings = settings
            self.customizationCount = customizationCount
        }
    }
}

extension Okta.EmailTemplateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var settings: Okta.HrefObject?
        @Named("defaultContent")
        public var defaultContent: Okta.HrefObject?
        public var customizations: Okta.HrefObject?
        public var test: Okta.HrefObject?

        public init(
            self _self: Okta.HrefObjectSelfLink? = nil,
            settings: Okta.HrefObject? = nil,
            defaultContent: Okta.HrefObject? = nil,
            customizations: Okta.HrefObject? = nil,
            test: Okta.HrefObject? = nil
        ) {
            self.`self` = _self
            self.settings = settings
            self.defaultContent = defaultContent
            self.customizations = customizations
            self.test = test
        }
    }
}
