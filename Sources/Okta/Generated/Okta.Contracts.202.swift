public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.RolesStep {
    public struct Governance: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep {
    public var governance: Okta.Path.Api.V1.UsersStep.RolesStep.Governance { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Governance {
    public func get() async throws(Okta.Failure) -> Okta.RoleGovernance { try await self.contract.api.v1.users.roles.governance.get(userId: self.userId, roleAssignmentId: self.roleAssignmentId) }
}
