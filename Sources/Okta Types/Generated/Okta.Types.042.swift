public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardRole: Hashable, Sendable, JSON.Coded {
        public var type: Okta.StandardRole.TypeValue
        @Named("assignmentType")
        public var assignmentType: Okta.StandardRole.AssignmentType?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var label: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Okta.StandardRole.Status?
        @Named("_embedded")
        public var embedded: Okta.StandardRole.Embedded?
        @Named("_links")
        public var links: Okta.LinksAssignee?

        public init(
            type: Okta.StandardRole.TypeValue,
            assignmentType: Okta.StandardRole.AssignmentType? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            label: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Okta.StandardRole.Status? = nil,
            embedded: Okta.StandardRole.Embedded? = nil,
            links: Okta.LinksAssignee? = nil
        ) {
            self.type = type
            self.assignmentType = assignmentType
            self.created = created
            self.id = id
            self.label = label
            self.lastUpdated = lastUpdated
            self.status = status
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.StandardRole.AssignmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLIENT": .client
            case "GROUP": .group
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "CLIENT"
        case .group: "GROUP"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Okta.StandardRole.Status {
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

extension Okta.StandardRole.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_CERTIFICATIONS_ADMIN": .accessCertificationsAdmin
            case "ACCESS_REQUESTS_ADMIN": .accessRequestsAdmin
            case "API_ACCESS_MANAGEMENT_ADMIN": .apiAccessManagementAdmin
            case "APP_ADMIN": .appAdmin
            case "CUSTOM": .custom
            case "GROUP_MEMBERSHIP_ADMIN": .groupMembershipAdmin
            case "HELP_DESK_ADMIN": .helpDeskAdmin
            case "ORG_ADMIN": .orgAdmin
            case "READ_ONLY_ADMIN": .readOnlyAdmin
            case "REPORT_ADMIN": .reportAdmin
            case "SUPER_ADMIN": .superAdmin
            case "USER_ADMIN": .userAdmin
            case "WORKFLOWS_ADMIN": .workflowsAdmin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessCertificationsAdmin: "ACCESS_CERTIFICATIONS_ADMIN"
        case .accessRequestsAdmin: "ACCESS_REQUESTS_ADMIN"
        case .apiAccessManagementAdmin: "API_ACCESS_MANAGEMENT_ADMIN"
        case .appAdmin: "APP_ADMIN"
        case .custom: "CUSTOM"
        case .groupMembershipAdmin: "GROUP_MEMBERSHIP_ADMIN"
        case .helpDeskAdmin: "HELP_DESK_ADMIN"
        case .orgAdmin: "ORG_ADMIN"
        case .readOnlyAdmin: "READ_ONLY_ADMIN"
        case .reportAdmin: "REPORT_ADMIN"
        case .superAdmin: "SUPER_ADMIN"
        case .userAdmin: "USER_ADMIN"
        case .workflowsAdmin: "WORKFLOWS_ADMIN"
        case .other(let value): value
        }
    }
}

extension Okta.StandardRole.Embedded.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Catalog: Hashable, Sendable, JSON.Coded {
        public var apps: [Okta.CatalogApplication]?

        public init(apps: [Okta.CatalogApplication]? = nil) {
            self.apps = apps
        }
    }
}

extension Okta.StandardRole.Embedded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var groups: [Okta.Group]?
        public var catalog: Okta.StandardRole.Embedded.Targets.Catalog?

        public init(groups: [Okta.Group]? = nil, catalog: Okta.StandardRole.Embedded.Targets.Catalog? = nil) {
            self.groups = groups
            self.catalog = catalog
        }
    }
}

extension Okta.StandardRole {
    public enum AssignmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case group
        case user
        case other(String)
    }
}

extension Okta.StandardRole {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.StandardRole {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessCertificationsAdmin
        case accessRequestsAdmin
        case apiAccessManagementAdmin
        case appAdmin
        case custom
        case groupMembershipAdmin
        case helpDeskAdmin
        case orgAdmin
        case readOnlyAdmin
        case reportAdmin
        case superAdmin
        case userAdmin
        case workflowsAdmin
        case other(String)
    }
}

extension Okta.StandardRole {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var targets: Okta.StandardRole.Embedded.Targets?

        public init(targets: Okta.StandardRole.Embedded.Targets? = nil) {
            self.targets = targets
        }
    }
}
