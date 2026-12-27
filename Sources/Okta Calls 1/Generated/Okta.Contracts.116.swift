import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.Iam.RolesStep {
    public struct Permissions: Sendable {
        package let contract: OktaContracts.API
        package let roleIdOrLabel: String
    }
}

extension Okta.Path.Api.V1.Iam.RolesStep {
    public var permissions: Okta.Path.Api.V1.Iam.RolesStep.Permissions { .init(contract: contract, roleIdOrLabel: roleIdOrLabel) }
}

extension Okta.Path.Api.V1.Iam.RolesStep.Permissions {
    public func get() async throws(Okta.Failure) -> Okta.Permissions { try await self.contract.api.v1.iam.roles.permissions.get(roleIdOrLabel: self.roleIdOrLabel) }
}
