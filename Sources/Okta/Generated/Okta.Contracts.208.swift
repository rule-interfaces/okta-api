public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog {
    public struct AppInstance: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let roleAssignmentId: String
        package let appName: String
        package let appId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog {
    public func appInstance(_ appName: String, _ appId: String) -> Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog.AppInstance {
        .init(contract: contract, userId: userId, roleAssignmentId: roleAssignmentId, appName: appName, appId: appId)
    }
}

extension Okta.Path.Api.V1.UsersStep.RolesStep.Targets.Catalog.AppInstance {
    public func replace() async throws(Okta.Failure) {
        try await self.contract.api.v1.users.roles.targets.catalog.apps.replace(userId: self.userId, roleAssignmentId: self.roleAssignmentId, appName: self.appName, appId: self.appId)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.users.roles.targets.catalog.apps.delete(userId: self.userId, roleAssignmentId: self.roleAssignmentId, appName: self.appName, appId: self.appId)
    }
}
