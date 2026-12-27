import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.RateLimitSettings {
    public struct WarningThreshold: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.RateLimitSettings {
    public var warningThreshold: Okta.Path.Api.V1.RateLimitSettings.WarningThreshold { .init(contract: contract) }
}

extension Okta.Path.Api.V1.RateLimitSettings.WarningThreshold {
    public func get() async throws(Okta.Failure) -> Okta.RateLimitWarningThresholdResponse { try await self.contract.api.v1.rateLimitSettings.warningThreshold.get() }

    public func replace(warningThreshold: Int64) async throws(Okta.Failure) -> Okta.RateLimitWarningThresholdResponse {
        try await self.contract.api.v1.rateLimitSettings.warningThreshold.replace(OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Request.Replace(warningThreshold: warningThreshold))
    }
}
