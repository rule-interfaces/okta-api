public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogApplication: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var features: [String]?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("signOnModes")
        public var signOnModes: [String]?
        public var status: Okta.CatalogApplication.Status?
        @Named("verificationStatus")
        public var verificationStatus: String?
        public var website: String?
        @Named("_links")
        public var links: Okta.CatalogApplication.Links?

        public init(
            category: String? = nil,
            description: String? = nil,
            displayName: String? = nil,
            features: [String]? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            signOnModes: [String]? = nil,
            status: Okta.CatalogApplication.Status? = nil,
            verificationStatus: String? = nil,
            website: String? = nil,
            links: Okta.CatalogApplication.Links? = nil
        ) {
            self.category = category
            self.description = description
            self.displayName = displayName
            self.features = features
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.signOnModes = signOnModes
            self.status = status
            self.verificationStatus = verificationStatus
            self.website = website
            self.links = links
        }
    }
}

extension Okta.CatalogApplication.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.CatalogApplication {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.CatalogApplication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var logo: [Okta.HrefObjectLogoLink]?
        public var `self`: Okta.HrefObjectSelfLink?

        public init(logo: [Okta.HrefObjectLogoLink]? = nil, self _self: Okta.HrefObjectSelfLink? = nil) {
            self.logo = logo
            self.`self` = _self
        }
    }
}
