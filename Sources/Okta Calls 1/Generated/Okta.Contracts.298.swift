import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep {
    public struct Tokens: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let clientId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep {
    public var tokens: Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep.Tokens { .init(contract: contract, authServerId: authServerId, clientId: clientId) }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep.Tokens {
    public func list(expand: String? = nil, after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [Okta.OAuth2RefreshToken] {
        try await self.contract.api.v1.authorizationServers.clients.tokens.list(
            authServerId: self.authServerId,
            clientId: self.clientId,
            OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request.ListQuery(expand: expand, after: after, limit: limit)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.authorizationServers.clients.tokens.delete(authServerId: self.authServerId, clientId: self.clientId) }
}
