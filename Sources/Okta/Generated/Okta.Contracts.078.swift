public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets {
    public var groups: Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Groups { .init(contract: contract, groupId: groupId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Groups {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.Group] {
        try await self.contract.api.v1.groups.roles.targets.groups.list(
            groupId: self.groupId,
            roleAssignmentId: self.roleAssignmentId,
            OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Request.ListQuery(after: after, limit: limit)
        )
    }
}
