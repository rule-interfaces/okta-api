import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam {
    public struct RolesStep: Sendable {
        package let contract: OktaContracts.API
        package let roleIdOrLabel: String
    }
}

extension Okta.Path.Api.V1.Iam {
    public func roles(_ roleIdOrLabel: String) -> Okta.Path.Api.V1.Iam.RolesStep { .init(contract: contract, roleIdOrLabel: roleIdOrLabel) }
}

extension Okta.Path.Api.V1.Iam.RolesStep {
    public func get() async throws(Okta.Failure) -> Okta.IamRole { try await self.contract.api.v1.iam.roles.get(roleIdOrLabel: self.roleIdOrLabel) }

    public func replace(description: String, label: String) async throws(Okta.Failure) -> Okta.IamRole {
        try await self.contract.api.v1.iam.roles.replace(roleIdOrLabel: self.roleIdOrLabel, OktaContracts3.Api.V1.Iam.Roles.Request.Replace(description: description, label: label))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.iam.roles.delete(roleIdOrLabel: self.roleIdOrLabel) }
}
