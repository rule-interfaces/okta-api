public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog {
    public struct Apps: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog {
    public var apps: Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog.Apps { .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog.Apps {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.CatalogApplication] {
        try await self.contract.api.v1.users.roles.targets.catalog.apps.list(
            userId: self.userId,
            roleAssignmentId: self.roleAssignmentId,
            OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.Request.ListQuery(after: after, limit: limit)
        )
    }

    public func replace() async throws(Okta.Failure) { try await self.contract.api.v1.users.roles.targets.catalog.apps.replace(userId: self.userId, roleAssignmentId: self.roleAssignmentId) }
}
