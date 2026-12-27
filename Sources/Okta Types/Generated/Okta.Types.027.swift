import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WellKnownURIsRoot: Hashable, Sendable, JSON.Coded {
        @Named("_embedded")
        public var embedded: Okta.WellKnownURIsRoot.Embedded?
        @Named("_links")
        public var links: Okta.WellKnownURIsRoot.Links?

        public init(embedded: Okta.WellKnownURIsRoot.Embedded? = nil, links: Okta.WellKnownURIsRoot.Links? = nil) {
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.WellKnownURIsRoot.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppleAppSiteAssociation: Hashable, Sendable, JSON.Coded {
        public var customized: Okta.WellKnownURIObjectResponse?

        public init(customized: Okta.WellKnownURIObjectResponse? = nil) {
            self.customized = customized
        }
    }
}

extension Okta.WellKnownURIsRoot.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetlinksJson: Hashable, Sendable, JSON.Coded {
        public var customized: Okta.WellKnownURIArrayResponse?

        public init(customized: Okta.WellKnownURIArrayResponse? = nil) {
            self.customized = customized
        }
    }
}

extension Okta.WellKnownURIsRoot.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webauthn: Hashable, Sendable, JSON.Coded {
        public var customized: Okta.WellKnownURIObjectResponse?

        public init(customized: Okta.WellKnownURIObjectResponse? = nil) {
            self.customized = customized
        }
    }
}

extension Okta.WellKnownURIsRoot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        @Named("apple-app-site-association")
        public var appleAppSiteAssociation: Okta.WellKnownURIsRoot.Embedded.AppleAppSiteAssociation?
        @Named("assetlinks.json")
        public var assetlinksJson: Okta.WellKnownURIsRoot.Embedded.AssetlinksJson?
        public var webauthn: Okta.WellKnownURIsRoot.Embedded.Webauthn?

        public init(
            appleAppSiteAssociation: Okta.WellKnownURIsRoot.Embedded.AppleAppSiteAssociation? = nil,
            assetlinksJson: Okta.WellKnownURIsRoot.Embedded.AssetlinksJson? = nil,
            webauthn: Okta.WellKnownURIsRoot.Embedded.Webauthn? = nil
        ) {
            self.appleAppSiteAssociation = appleAppSiteAssociation
            self.assetlinksJson = assetlinksJson
            self.webauthn = webauthn
        }
    }
}

extension Okta.WellKnownURIsRoot {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        @Named("apple-app-site-association")
        public var appleAppSiteAssociation: Okta.HrefObject?
        @Named("assetlinks.json")
        public var assetlinksJson: Okta.HrefObject?
        public var webauthn: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, appleAppSiteAssociation: Okta.HrefObject? = nil, assetlinksJson: Okta.HrefObject? = nil, webauthn: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.appleAppSiteAssociation = appleAppSiteAssociation
            self.assetlinksJson = assetlinksJson
            self.webauthn = webauthn
        }
    }
}
