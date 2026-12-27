import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep {
    public struct TokensStep: Sendable {
        package let contract: OktaContracts.API
        package let authServerId: String
        package let clientId: String
        package let tokenId: String
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep {
    public func tokens(_ tokenId: String) -> Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep.TokensStep {
        .init(contract: contract, authServerId: authServerId, clientId: clientId, tokenId: tokenId)
    }
}

extension Okta.Path.Api.V1.AuthorizationServersStep.ClientsStep.TokensStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.OAuth2RefreshToken {
        try await self.contract.api.v1.authorizationServers.clients.tokens.get(
            authServerId: self.authServerId,
            clientId: self.clientId,
            tokenId: self.tokenId,
            OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Request.GetQuery(expand: expand)
        )
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.authorizationServers.clients.tokens.delete(authServerId: self.authServerId, clientId: self.clientId, tokenId: self.tokenId)
    }
}
