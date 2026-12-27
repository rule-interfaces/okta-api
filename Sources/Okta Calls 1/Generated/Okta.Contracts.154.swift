import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org.Factors.YubikeyToken {
    public struct TokensStep: Sendable {
        package let contract: OktaContracts.API
        package let tokenId: String
    }
}

extension Okta.Path.Api.V1.Org.Factors.YubikeyToken {
    public func tokens(_ tokenId: String) -> Okta.Path.Api.V1.Org.Factors.YubikeyToken.TokensStep { .init(contract: contract, tokenId: tokenId) }
}

extension Okta.Path.Api.V1.Org.Factors.YubikeyToken.TokensStep {
    public func get() async throws(Okta.Failure) -> Okta.UserFactorYubikeyOtpToken { try await self.contract.api.v1.org.factors.yubikeyToken.tokens.get(tokenId: self.tokenId) }
}
