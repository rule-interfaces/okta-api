public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog {
    public struct App: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
        package let appName: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog {
    public func app(_ appName: String) -> Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.App {
        .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId, appName: appName)
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.App {
    public func replace() async throws(Okta.Failure) {
        try await self.contract.oauth2.v1.clients.roles.targets.catalog.apps.replace(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId, appName: self.appName)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.oauth2.v1.clients.roles.targets.catalog.apps.delete(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId, appName: self.appName)
    }
}
