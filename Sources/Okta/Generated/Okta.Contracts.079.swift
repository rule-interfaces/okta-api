public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets {
    public struct Group: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
        package let roleAssignmentId: String
        package let targetGroupId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets {
    public func group(_ targetGroupId: String) -> Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Group {
        .init(contract: contract, groupId: groupId, roleAssignmentId: roleAssignmentId, targetGroupId: targetGroupId)
    }
}

extension Okta.Path.Api.V1.GroupsStep.RolesStep.Targets.Group {
    public func replace() async throws(Okta.Failure) {
        try await self.contract.api.v1.groups.roles.targets.groups.replace(groupId: self.groupId, roleAssignmentId: self.roleAssignmentId, targetGroupId: self.targetGroupId)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.groups.roles.targets.groups.delete(groupId: self.groupId, roleAssignmentId: self.roleAssignmentId, targetGroupId: self.targetGroupId)
    }
}
