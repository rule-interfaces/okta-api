import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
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
