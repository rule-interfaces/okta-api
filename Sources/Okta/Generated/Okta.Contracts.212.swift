public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep {
    public struct Resources: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
        package let grantId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep {
    public var resources: Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep.Resources { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId, grantId: grantId) }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep.Resources {
    public func get() async throws(Okta.Failure) -> Okta.RoleGovernanceResources {
        try await self.contract.api.v1.users.roles.governance.resources.get(userId: self.userId, roleAssignmentId: self.roleAssignmentId, grantId: self.grantId)
    }
}
