public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog {
    public struct Apps: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog {
    public var apps: Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.Apps { .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.Apps {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.CatalogApplication] {
        try await self.contract.oauth2.v1.clients.roles.targets.catalog.apps.list(
            clientId: self.clientId,
            roleAssignmentId: self.roleAssignmentId,
            OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.Request.ListQuery(after: after, limit: limit)
        )
    }
}
