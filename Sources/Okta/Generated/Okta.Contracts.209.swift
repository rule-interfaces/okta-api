public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets {
    public struct Group: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets {
    public func group(_ groupId: String) -> Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Group { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId, groupId: groupId) }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Group {
    public func replace() async throws(Okta.Failure) {
        try await self.contract.api.v1.users.roles.targets.groups.replace(userId: self.userId, roleAssignmentId: self.roleAssignmentId, groupId: self.groupId)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.users.roles.targets.groups.delete(userId: self.userId, roleAssignmentId: self.roleAssignmentId, groupId: self.groupId)
    }
}
