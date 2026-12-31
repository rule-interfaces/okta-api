import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGeneralSettingLinks: Hashable, Sendable, JSON.Coded {
        public var contacts: Okta.HrefObject?
        public var logo: Okta.HrefObject?
        @Named("oktaCommunication")
        public var oktaCommunication: Okta.OrgGeneralSettingLinks.OktaCommunication?
        @Named("oktaSupport")
        public var oktaSupport: Okta.HrefObject?
        public var preferences: Okta.HrefObject?
        @Named("uploadLogo")
        public var uploadLogo: Okta.HrefObject?

        public init(
            contacts: Okta.HrefObject? = nil,
            logo: Okta.HrefObject? = nil,
            oktaCommunication: Okta.OrgGeneralSettingLinks.OktaCommunication? = nil,
            oktaSupport: Okta.HrefObject? = nil,
            preferences: Okta.HrefObject? = nil,
            uploadLogo: Okta.HrefObject? = nil
        ) {
            self.contacts = contacts
            self.logo = logo
            self.oktaCommunication = oktaCommunication
            self.oktaSupport = oktaSupport
            self.preferences = preferences
            self.uploadLogo = uploadLogo
        }
    }
}

extension Okta.OrgGeneralSettingLinks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaCommunication: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var hints: Okta.HrefHints?
        public var name: String?
        public var templated: Bool?
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(href: String, hints: Okta.HrefHints? = nil, name: String? = nil, templated: Bool? = nil, type: String? = nil, additional: [String: JSON] = [:]) {
            self.href = href
            self.hints = hints
            self.name = name
            self.templated = templated
            self.type = type
            self.additional = additional
        }
    }
}
