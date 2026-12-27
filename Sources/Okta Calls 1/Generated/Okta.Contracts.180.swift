public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct PrincipalRateLimits: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var principalRateLimits: Okta.Path.Api.V1.PrincipalRateLimits { .init(contract: contract) }
}

extension Okta.Path.Api.V1.PrincipalRateLimits {
    public func list(filter: String, after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [Okta.PrincipalRateLimitEntity] {
        try await self.contract.api.v1.principalRateLimits.list(OktaContracts4.Api.V1.PrincipalRateLimits.Request.ListQuery(filter: filter, after: after, limit: limit))
    }

    public func create(
        principalId: String,
        principalType: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create.PrincipalType,
        createdBy: String? = nil,
        createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        defaultConcurrencyPercentage: Int64? = nil,
        defaultPercentage: Int64? = nil,
        id: String? = nil,
        lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBy: String? = nil,
        orgId: String? = nil
    ) async throws(Okta.Failure) -> Okta.PrincipalRateLimitEntity {
        try await self.contract.api.v1.principalRateLimits.create(
            OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create(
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
