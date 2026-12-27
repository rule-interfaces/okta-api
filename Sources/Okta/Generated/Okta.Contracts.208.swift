public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets {
    public var groups: Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Groups { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Groups {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.Group] {
        try await self.contract.api.v1.users.roles.targets.groups.list(
            userId: self.userId,
            roleAssignmentId: self.roleAssignmentId,
            OktaContracts5.Api.V1.Users.Roles.Targets.Groups.Request.ListQuery(after: after, limit: limit)
        )
    }
}
