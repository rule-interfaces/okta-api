import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2Scope: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var consent: Okta.OAuth2Scope.Consent?
        public var `default`: Bool?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        @Named("metadataPublish")
        public var metadataPublish: Okta.OAuth2Scope.MetadataPublish?
        public var optional: Bool?
        public var system: Bool?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            name: String,
            consent: Okta.OAuth2Scope.Consent? = nil,
            default: Bool? = nil,
            description: String? = nil,
            displayName: String? = nil,
            id: String? = nil,
            metadataPublish: Okta.OAuth2Scope.MetadataPublish? = nil,
            optional: Bool? = nil,
            system: Bool? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.name = name
            self.consent = consent
            self.`default` = `default`
            self.description = description
            self.displayName = displayName
            self.id = id
            self.metadataPublish = metadataPublish
            self.optional = optional
            self.system = system
            self.links = links
        }
    }
}

extension Okta.OAuth2Scope.Consent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLEXIBLE": .flexible
            case "IMPLICIT": .implicit
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flexible: "FLEXIBLE"
        case .implicit: "IMPLICIT"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2Scope.MetadataPublish {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_CLIENTS": .allClients
            case "NO_CLIENTS": .noClients
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allClients: "ALL_CLIENTS"
        case .noClients: "NO_CLIENTS"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2Scope {
    public enum Consent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flexible
        case implicit
        case required
        case other(String)
    }
}

extension Okta.OAuth2Scope {
    public enum MetadataPublish: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allClients
        case noClients
        case other(String)
    }
}
