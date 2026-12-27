import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppConfigActiveDirectory: Hashable, Sendable, JSON.Coded {
        @Named("distinguishedName")
        public var distinguishedName: String
        @Named("groupScope")
        public var groupScope: Okta.AppConfigActiveDirectory.GroupScope
        @Named("groupType")
        public var groupType: Okta.AppConfigActiveDirectory.GroupType
        @Named("samAccountName")
        public var samAccountName: String
        public var type: String?

        public init(distinguishedName: String, groupScope: Okta.AppConfigActiveDirectory.GroupScope, groupType: Okta.AppConfigActiveDirectory.GroupType, samAccountName: String, type: String? = nil) {
            self.distinguishedName = distinguishedName
            self.groupScope = groupScope
            self.groupType = groupType
            self.samAccountName = samAccountName
            self.type = type
        }
    }
}

extension Okta.AppConfigActiveDirectory.GroupScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOMAIN_LOCAL": .domainLocal
            case "GLOBAL": .global
            case "UNIVERSAL": .universal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .domainLocal: "DOMAIN_LOCAL"
        case .global: "GLOBAL"
        case .universal: "UNIVERSAL"
        case .other(let value): value
        }
    }
}

extension Okta.AppConfigActiveDirectory.GroupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISTRIBUTION": .distribution
            case "SECURITY": .security
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distribution: "DISTRIBUTION"
        case .security: "SECURITY"
        case .other(let value): value
        }
    }
}

extension Okta.AppConfigActiveDirectory {
    public enum GroupScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case domainLocal
        case global
        case universal
        case other(String)
    }
}

extension Okta.AppConfigActiveDirectory {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distribution
        case security
        case other(String)
    }
}
