public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.RateLimitSettings {
    public struct PerClient: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.RateLimitSettings {
    public var perClient: Okta.Path.Api.V1.RateLimitSettings.PerClient { .init(contract: contract) }
}

extension Okta.Path.Api.V1.RateLimitSettings.PerClient {
    public func get() async throws(Okta.Failure) -> Okta.PerClientRateLimitSettings { try await self.contract.api.v1.rateLimitSettings.perClient.get() }

    public func replace(
        defaultMode: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.DefaultMode,
        useCaseModeOverrides: OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace.UseCaseModeOverrides? = nil
    ) async throws(Okta.Failure) -> Okta.PerClientRateLimitSettings {
        try await self.contract.api.v1.rateLimitSettings.perClient.replace(
            OktaContracts5.Api.V1.RateLimitSettings.PerClient.Request.Replace(defaultMode: defaultMode, useCaseModeOverrides: useCaseModeOverrides)
        )
    }
}
