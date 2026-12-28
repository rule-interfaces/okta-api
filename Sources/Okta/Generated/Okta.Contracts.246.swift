public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog {
    public struct AppInstance: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
        package let appName: String
        package let appId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog {
    public func appInstance(_ appName: String, _ appId: String) -> Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.AppInstance {
        .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId, appName: appName, appId: appId)
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Catalog.AppInstance {
    public func replace() async throws(Okta.Failure) {
        try await self.contract.oauth2.v1.clients.roles.targets.catalog.apps.replace(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId, appName: self.appName, appId: self.appId)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.oauth2.v1.clients.roles.targets.catalog.apps.delete(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId, appName: self.appName, appId: self.appId)
    }
}
