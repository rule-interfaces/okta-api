public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRole: Hashable, Sendable, JSON.Coded {
        public var type: Okta.CustomRole.TypeValue
        @Named("assignmentType")
        public var assignmentType: Okta.CustomRole.AssignmentType?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var label: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resource-set")
        public var resourceSet: String?
        public var role: String?
        public var status: Okta.CustomRole.Status?
        @Named("_links")
        public var links: Okta.LinksCustomRoleResponse?

        public init(
            type: Okta.CustomRole.TypeValue,
            assignmentType: Okta.CustomRole.AssignmentType? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            label: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resourceSet: String? = nil,
            role: String? = nil,
            status: Okta.CustomRole.Status? = nil,
            links: Okta.LinksCustomRoleResponse? = nil
        ) {
            self.type = type
            self.assignmentType = assignmentType
            self.created = created
            self.id = id
            self.label = label
            self.lastUpdated = lastUpdated
            self.resourceSet = resourceSet
            self.role = role
            self.status = status
            self.links = links
        }
    }
}

extension Okta.CustomRole.AssignmentType {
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

extension Okta.CustomRole.Status {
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

extension Okta.CustomRole.TypeValue {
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

extension Okta.CustomRole {
    public enum AssignmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case group
        case user
        case other(String)
    }
}

extension Okta.CustomRole {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.CustomRole {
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
