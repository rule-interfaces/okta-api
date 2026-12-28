public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.GroupsStep {
    public struct RolesStep: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep {
    public func roles(_ roleAssignmentId: String) -> Okta.Path.Api.V1.GroupsStep.RolesStep { .init(contract: contract, groupId: groupId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Api.V1.GroupsStep.RolesStep {
    public func get() async throws(Okta.Failure) -> OktaContracts3.Api.V1.Groups.Roles.Reply.Get {
        try await self.contract.api.v1.groups.roles.get(groupId: self.groupId, roleAssignmentId: self.roleAssignmentId)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.groups.roles.delete(groupId: self.groupId, roleAssignmentId: self.roleAssignmentId) }
}
