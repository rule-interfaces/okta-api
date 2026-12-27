import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgPreferences: Hashable, Sendable, JSON.Coded {
        @Named("showEndUserFooter")
        public var showEndUserFooter: Bool?
        @Named("_links")
        public var links: Okta.OrgPreferences.Links?

        public init(showEndUserFooter: Bool? = nil, links: Okta.OrgPreferences.Links? = nil) {
            self.showEndUserFooter = showEndUserFooter
            self.links = links
        }
    }
}

extension Okta.OrgPreferences {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        @Named("hideEndUserFooter")
        public var hideEndUserFooter: Okta.HrefObject?
        @Named("showEndUserFooter")
        public var showEndUserFooter: Okta.HrefObject?

        public init(hideEndUserFooter: Okta.HrefObject? = nil, showEndUserFooter: Okta.HrefObject? = nil) {
            self.hideEndUserFooter = hideEndUserFooter
            self.showEndUserFooter = showEndUserFooter
        }
    }
}
