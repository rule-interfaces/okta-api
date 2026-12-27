public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardRoleAssignmentSchema: Hashable, Sendable, JSON.Coded {
        public var type: Okta.StandardRoleAssignmentSchema.TypeValue

        public init(type: Okta.StandardRoleAssignmentSchema.TypeValue) {
            self.type = type
        }
    }
}

extension Okta.StandardRoleAssignmentSchema.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_CERTIFICATIONS_ADMIN": .accessCertificationsAdmin
            case "ACCESS_REQUESTS_ADMIN": .accessRequestsAdmin
            case "API_ACCESS_MANAGEMENT_ADMIN": .apiAccessManagementAdmin
            case "APP_ADMIN": .appAdmin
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

extension Okta.StandardRoleAssignmentSchema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessCertificationsAdmin
        case accessRequestsAdmin
        case apiAccessManagementAdmin
        case appAdmin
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
