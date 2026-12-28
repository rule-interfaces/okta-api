public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets {
    public struct Group: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
        package let groupId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets {
    public func group(_ groupId: String) -> Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Group {
        .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId, groupId: groupId)
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Group {
    public func replace() async throws(Okta.Failure) {
        try await self.contract.oauth2.v1.clients.roles.targets.groups.replace(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId, groupId: self.groupId)
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.oauth2.v1.clients.roles.targets.groups.delete(clientId: self.clientId, roleAssignmentId: self.roleAssignmentId, groupId: self.groupId)
    }
}
