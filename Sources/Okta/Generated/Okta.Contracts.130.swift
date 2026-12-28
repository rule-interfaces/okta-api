public import Coder
public import IETF_RFC_3339
public import Okta_Calls_1
public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct PrincipalRateLimitsStep: Sendable {
        package let contract: OktaContracts.API
        package let principalRateLimitId: String
    }
}

extension Okta.Path.Api.V1 {
    public func principalRateLimits(_ principalRateLimitId: String) -> Okta.Path.Api.V1.PrincipalRateLimitsStep { .init(contract: contract, principalRateLimitId: principalRateLimitId) }
}

extension Okta.Path.Api.V1.PrincipalRateLimitsStep {
    public func get() async throws(Okta.Failure) -> Okta.PrincipalRateLimitEntity { try await self.contract.api.v1.principalRateLimits.get(principalRateLimitId: self.principalRateLimitId) }

    public func replace(
        principalId: String,
        principalType: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace.PrincipalType,
        createdBy: String? = nil,
        createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        defaultConcurrencyPercentage: Int64? = nil,
        defaultPercentage: Int64? = nil,
        id: String? = nil,
        lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBy: String? = nil,
        orgId: String? = nil
    ) async throws(Okta.Failure) -> Okta.PrincipalRateLimitEntity {
        try await self.contract.api.v1.principalRateLimits.replace(
            principalRateLimitId: self.principalRateLimitId,
            OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace(
                principalId: principalId,
                principalType: principalType,
                createdBy: createdBy,
                createdDate: createdDate,
                defaultConcurrencyPercentage: defaultConcurrencyPercentage,
                defaultPercentage: defaultPercentage,
                id: id,
                lastUpdate: lastUpdate,
                lastUpdatedBy: lastUpdatedBy,
                orgId: orgId
            )
        )
    }
}
