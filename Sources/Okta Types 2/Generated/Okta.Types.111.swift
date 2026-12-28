import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgOktaCommunicationSetting: Hashable, Sendable, JSON.Coded {
        @Named("optOutEmailUsers")
        public var optOutEmailUsers: Bool?
        @Named("_links")
        public var links: Okta.OrgOktaCommunicationSetting.Links?

        public init(optOutEmailUsers: Bool? = nil, links: Okta.OrgOktaCommunicationSetting.Links? = nil) {
            self.optOutEmailUsers = optOutEmailUsers
            self.links = links
        }
    }
}

extension Okta.OrgOktaCommunicationSetting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        @Named("optIn")
        public var optIn: Okta.HrefObject?
        @Named("optOut")
        public var optOut: Okta.HrefObject?

        public init(optIn: Okta.HrefObject? = nil, optOut: Okta.HrefObject? = nil) {
            self.optIn = optIn
            self.optOut = optOut
        }
    }
}
