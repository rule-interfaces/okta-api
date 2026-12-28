public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep.ClientsStep {
    public struct TokensStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let clientId: String
        package let tokenId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.ClientsStep {
    public func tokens(_ tokenId: String) -> Okta.Path.Api.V1.UsersStep.ClientsStep.TokensStep { .init(contract: contract, userId: userId, clientId: clientId, tokenId: tokenId) }
}

extension Okta.Path.Api.V1.UsersStep.ClientsStep.TokensStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.OAuth2RefreshToken {
        try await self.contract.api.v1.users.clients.tokens.get(
            userId: self.userId,
            clientId: self.clientId,
            tokenId: self.tokenId,
            OktaContracts5.Api.V1.Users.Clients.Tokens.Request.GetQuery(expand: expand)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.users.clients.tokens.delete(userId: self.userId, clientId: self.clientId, tokenId: self.tokenId) }
}
