public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastMembershipUpdated")
        public var lastMembershipUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("objectClass")
        public var objectClass: [String]?
        public var profile: Okta.GroupProfile?
        public var type: Okta.Group.TypeValue?
        @Named("_embedded")
        public var embedded: Okta.Group.Embedded?
        @Named("_links")
        public var links: Okta.Group.Links?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastMembershipUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectClass: [String]? = nil,
            profile: Okta.GroupProfile? = nil,
            type: Okta.Group.TypeValue? = nil,
            embedded: Okta.Group.Embedded? = nil,
            links: Okta.Group.Links? = nil
        ) {
            self.created = created
            self.id = id
            self.lastMembershipUpdated = lastMembershipUpdated
            self.lastUpdated = lastUpdated
            self.objectClass = objectClass
            self.profile = profile
            self.type = type
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.Group.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP_GROUP": .appGroup
            case "BUILT_IN": .builtIn
            case "OKTA_GROUP": .oktaGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appGroup: "APP_GROUP"
        case .builtIn: "BUILT_IN"
        case .oktaGroup: "OKTA_GROUP"
        case .other(let value): value
        }
    }
}

extension Okta.Group.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        @Named("usersCount")
        public var usersCount: Int32?
        @Named("appsCount")
        public var appsCount: Int32?
        @Named("groupPushMappingsCount")
        public var groupPushMappingsCount: Int32?
        @Named("hasAdminPrivlege")
        public var hasAdminPrivlege: Bool?

        public init(usersCount: Int32? = nil, appsCount: Int32? = nil, groupPushMappingsCount: Int32? = nil, hasAdminPrivlege: Bool? = nil) {
            self.usersCount = usersCount
            self.appsCount = appsCount
            self.groupPushMappingsCount = groupPushMappingsCount
            self.hasAdminPrivlege = hasAdminPrivlege
        }
    }
}

extension Okta.Group.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var label: String?
        @Named("signOnMode")
        public var signOnMode: String?

        public init(id: String? = nil, name: String? = nil, label: String? = nil, signOnMode: String? = nil) {
            self.id = id
            self.name = name
            self.label = label
            self.signOnMode = signOnMode
        }
    }
}

extension Okta.Group {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appGroup
        case builtIn
        case oktaGroup
        case other(String)
    }
}

extension Okta.Group {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var stats: Okta.Group.Embedded.Stats?
        public var app: Okta.Group.Embedded.App?

        public init(stats: Okta.Group.Embedded.Stats? = nil, app: Okta.Group.Embedded.App? = nil) {
            self.stats = stats
            self.app = app
        }
    }
}

extension Okta.Group {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var apps: Okta.HrefObject?
        public var logo: [Okta.HrefObject]?
        public var source: Okta.HrefObject?
        public var users: Okta.HrefObject?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, apps: Okta.HrefObject? = nil, logo: [Okta.HrefObject]? = nil, source: Okta.HrefObject? = nil, users: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.apps = apps
            self.logo = logo
            self.source = source
            self.users = users
        }
    }
}
