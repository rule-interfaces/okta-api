import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.RolesStep {
    public struct PermissionsStep: Sendable {
        package let contract: OktaContracts.API
        package let roleIdOrLabel: String
        package let permissionType: String
    }
}

extension Okta.Path.Api.V1.Iam.RolesStep {
    public func permissions(_ permissionType: String) -> Okta.Path.Api.V1.Iam.RolesStep.PermissionsStep { .init(contract: contract, roleIdOrLabel: roleIdOrLabel, permissionType: permissionType) }
}

extension Okta.Path.Api.V1.Iam.RolesStep.PermissionsStep {
    public func get() async throws(Okta.Failure) -> Okta.Permission {
        try await self.contract.api.v1.iam.roles.permissions.get(roleIdOrLabel: self.roleIdOrLabel, permissionType: self.permissionType)
    }

    public func update(conditions: Okta.PermissionConditions? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.iam.roles.permissions.update(
            roleIdOrLabel: self.roleIdOrLabel,
            permissionType: self.permissionType,
            OktaContracts3.Api.V1.Iam.Roles.Permissions.Request.Update(conditions: conditions)
        )
    }

    public func replace(conditions: Okta.PermissionConditions? = nil) async throws(Okta.Failure) -> Okta.Permission {
        try await self.contract.api.v1.iam.roles.permissions.replace(
            roleIdOrLabel: self.roleIdOrLabel,
            permissionType: self.permissionType,
            OktaContracts3.Api.V1.Iam.Roles.Permissions.Request.Replace(conditions: conditions)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.iam.roles.permissions.delete(roleIdOrLabel: self.roleIdOrLabel, permissionType: self.permissionType) }
}
