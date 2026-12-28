public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.Oauth2.V1.ClientsStep {
    public struct RolesStep: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep {
    public func roles(_ roleAssignmentId: String) -> Okta.Path.Oauth2.V1.ClientsStep.RolesStep { .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep {
    public func get() async throws(Okta.Failure) -> OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.Get {
        try await self.contract.oauth2.v1.clients.roles.get(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.oauth2.v1.clients.roles.delete(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId) }
}
