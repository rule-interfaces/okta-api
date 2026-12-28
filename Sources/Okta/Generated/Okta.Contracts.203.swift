public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.RolesStep {
    public struct Targets: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep {
    public var targets: Okta.Path.Api.V1.UsersStep.RolesStep.Targets { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets {
    public func list(
        assignmentType: OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery.AssignmentType? = nil,
        after: String? = nil,
        limit: Int64? = nil
    ) async throws(Okta.Failure) -> [Okta.RoleTarget] {
        try await self.contract.api.v1.users.roles.targets.list(
            userId: self.userId,
            roleAssignmentId: self.roleAssignmentId,
            OktaContracts5.Api.V1.Users.Roles.Targets.Request.ListQuery(assignmentType: assignmentType, after: after, limit: limit)
        )
    }
}
