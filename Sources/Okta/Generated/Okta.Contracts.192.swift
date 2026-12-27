public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.ClientsStep {
    public struct Grants: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let clientId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.ClientsStep {
    public var grants: Okta.Path.Api.V1.UsersStep.ClientsStep.Grants { .init(contract: contract, userId: userId, clientId: clientId) }
}

extension Okta.Path.Api.V1.UsersStep.ClientsStep.Grants {
    public func list(expand: String? = nil, after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [Okta.OAuth2ScopeConsentGrant] {
        try await self.contract.api.v1.users.clients.grants.list(
            userId: self.userId,
            clientId: self.clientId,
            OktaContracts5.Api.V1.Users.Clients.Grants.Request.ListQuery(expand: expand, after: after, limit: limit)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.users.clients.grants.delete(userId: self.userId, clientId: self.clientId) }
}
