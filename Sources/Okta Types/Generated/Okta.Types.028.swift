import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandWithEmbedded: Hashable, Sendable, JSON.Coded {
        @Named("_embedded")
        public var embedded: Okta.BrandWithEmbedded.Embedded?
        @Named("_links")
        public var links: Okta.BrandWithEmbedded.Links?
        @Named("agreeToCustomPrivacyPolicy")
        public var agreeToCustomPrivacyPolicy: Bool?
        @Named("customPrivacyPolicyUrl")
        public var customPrivacyPolicyUrl: String?
        @Named("defaultApp")
        public var defaultApp: Okta.DefaultApp?
        @Named("emailDomainId")
        public var emailDomainId: String?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var locale: String?
        public var name: String?
        @Named("removePoweredByOkta")
        public var removePoweredByOkta: Bool?

        public init(
            embedded: Okta.BrandWithEmbedded.Embedded? = nil,
            links: Okta.BrandWithEmbedded.Links? = nil,
            agreeToCustomPrivacyPolicy: Bool? = nil,
            customPrivacyPolicyUrl: String? = nil,
            defaultApp: Okta.DefaultApp? = nil,
            emailDomainId: String? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            locale: String? = nil,
            name: String? = nil,
            removePoweredByOkta: Bool? = nil
        ) {
            self.embedded = embedded
            self.links = links
            self.agreeToCustomPrivacyPolicy = agreeToCustomPrivacyPolicy
            self.customPrivacyPolicyUrl = customPrivacyPolicyUrl
            self.defaultApp = defaultApp
            self.emailDomainId = emailDomainId
            self.id = id
            self.isDefault = isDefault
            self.locale = locale
            self.name = name
            self.removePoweredByOkta = removePoweredByOkta
        }
    }
}

extension Okta.BrandWithEmbedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var themes: [Okta.ThemeResponse]?
        public var domains: [Okta.DomainResponse]?
        @Named("emailDomain")
        public var emailDomain: Okta.EmailDomainResponse?

        public init(themes: [Okta.ThemeResponse]? = nil, domains: [Okta.DomainResponse]? = nil, emailDomain: Okta.EmailDomainResponse? = nil) {
            self.themes = themes
            self.domains = domains
            self.emailDomain = emailDomain
        }
    }
}

extension Okta.BrandWithEmbedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var themes: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, themes: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.themes = themes
        }
    }
}
