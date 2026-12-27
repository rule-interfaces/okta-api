public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
        package let roleAssignmentId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets {
    public var groups: Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Groups { .init(contract: contract, clientId: clientId, roleAssignmentId: roleAssignmentId) }
}

extension Okta.Path.Oauth2.V1.ClientsStep.RolesStep.Targets.Groups {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.Group] {
        try await self.contract.oauth2.v1.clients.roles.targets.groups.list(
            clientId: self.clientId,
            roleAssignmentId: self.roleAssignmentId,
            OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Request.ListQuery(after: after, limit: limit)
        )
    }
}
