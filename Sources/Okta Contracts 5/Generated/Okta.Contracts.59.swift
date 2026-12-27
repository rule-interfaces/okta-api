public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Governance: Governance.Interface, Sendable {
        public protocol Interface {
            var resources: OktaContracts5.Api.V1.Users.Roles.Governance.Resources { get }
            func get(userId: String, roleAssignmentId: String) async throws(Okta.Failure) -> Okta.RoleGovernance
            func get(userId: String, roleAssignmentId: String, grantId: String) async throws(Okta.Failure) -> Okta.RoleGovernanceSource
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Governance: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Roles.Governance.GetUserIdRoleAssignmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
        "governance"
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Governance.GetUserIdRoleAssignmentIdGrantId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
        "governance"
        \.grantId
    }
}
