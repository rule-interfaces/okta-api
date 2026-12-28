public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct RolesStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func roles(_ roleAssignmentId: String) -> Okta.Path.Api.V1.UsersStep.RolesStep { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep {
    public func get() async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Roles.Reply.Get {
        try await self.contract.api.v1.users.roles.get(userId: self.userId, roleAssignmentId: self.roleAssignmentId)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.users.roles.delete(userId: self.userId, roleAssignmentId: self.roleAssignmentId) }
}
