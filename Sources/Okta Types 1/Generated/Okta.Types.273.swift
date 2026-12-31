import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WsFederationApplicationSettingsApplication: Hashable, Sendable, JSON.Coded {
        @Named("audienceRestriction")
        public var audienceRestriction: String
        @Named("authnContextClassRef")
        public var authnContextClassRef: String
        @Named("groupValueFormat")
        public var groupValueFormat: Okta.WsFederationApplicationSettingsApplication.GroupValueFormat
        @Named("nameIDFormat")
        public var nameIdFormat: String
        @Named("siteURL")
        public var siteUrl: String
        @Named("usernameAttribute")
        public var usernameAttribute: Okta.WsFederationApplicationSettingsApplication.UsernameAttribute
        @Named("wReplyURL")
        public var wReplyUrl: String
        @Named("attributeStatements")
        public var attributeStatements: String?
        @Named("groupFilter")
        public var groupFilter: String?
        @Named("groupName")
        public var groupName: String?
        public var realm: String?
        @Named("wReplyOverride")
        public var wReplyOverride: Bool?

        public init(
            audienceRestriction: String,
            authnContextClassRef: String,
            groupValueFormat: Okta.WsFederationApplicationSettingsApplication.GroupValueFormat,
            nameIdFormat: String,
            siteUrl: String,
            usernameAttribute: Okta.WsFederationApplicationSettingsApplication.UsernameAttribute,
            wReplyUrl: String,
            attributeStatements: String? = nil,
            groupFilter: String? = nil,
            groupName: String? = nil,
            realm: String? = nil,
            wReplyOverride: Bool? = nil
        ) {
            self.audienceRestriction = audienceRestriction
            self.authnContextClassRef = authnContextClassRef
            self.groupValueFormat = groupValueFormat
            self.nameIdFormat = nameIdFormat
            self.siteUrl = siteUrl
            self.usernameAttribute = usernameAttribute
            self.wReplyUrl = wReplyUrl
            self.attributeStatements = attributeStatements
            self.groupFilter = groupFilter
            self.groupName = groupName
            self.realm = realm
            self.wReplyOverride = wReplyOverride
        }
    }
}

extension Okta.WsFederationApplicationSettingsApplication.GroupValueFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windowsDomainQualifiedName": .windowsDomainQualifiedName
            case "samAccountName": .samAccountName
            case "dn": .dn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windowsDomainQualifiedName: "windowsDomainQualifiedName"
        case .samAccountName: "samAccountName"
        case .dn: "dn"
        case .other(let value): value
        }
    }
}

extension Okta.WsFederationApplicationSettingsApplication.UsernameAttribute {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "username": .username
            case "upn": .upn
            case "upnAndUsername": .upnAndUsername
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .username: "username"
        case .upn: "upn"
        case .upnAndUsername: "upnAndUsername"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Okta.WsFederationApplicationSettingsApplication {
    public enum GroupValueFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windowsDomainQualifiedName
        case samAccountName
        case dn
        case other(String)
    }
}

extension Okta.WsFederationApplicationSettingsApplication {
    public enum UsernameAttribute: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case username
        case upn
        case upnAndUsername
        case none
        case other(String)
    }
}
