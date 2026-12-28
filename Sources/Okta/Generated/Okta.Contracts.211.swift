public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.RolesStep {
    public struct GovernanceStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
        package let grantId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep {
    public func governance(_ grantId: String) -> Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep {
        .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId, grantId: grantId)
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.GovernanceStep {
    public func get() async throws(Okta.Failure) -> Okta.RoleGovernanceSource {
        try await self.contract.api.v1.users.roles.governance.get(userId: self.userId, roleAssignmentId: self.roleAssignmentId, grantId: self.grantId)
    }
}
