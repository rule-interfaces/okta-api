import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct TokensStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
        package let tokenId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public func tokens(_ tokenId: String) -> Okta.Path.Api.V1.AppsStep.TokensStep { .init(contract: contract, appId: appId, tokenId: tokenId) }
}

extension Okta.Path.Api.V1.AppsStep.TokensStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.OAuth2RefreshToken {
        try await self.contract.api.v1.apps.tokens.get(appId: self.appId, tokenId: self.tokenId, OktaContracts1.Api.V1.Apps.Tokens.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apps.tokens.delete(appId: self.appId, tokenId: self.tokenId) }
}
