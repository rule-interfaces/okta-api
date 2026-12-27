public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org.Factors.YubikeyToken {
    public struct Tokens: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Factors.YubikeyToken {
    public var tokens: Okta.Path.Api.V1.Org.Factors.YubikeyToken.Tokens { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Factors.YubikeyToken.Tokens {
    public func list(
        after: String? = nil,
        expand: String? = nil,
        filter: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.Filter? = nil,
        forDownload: Bool? = nil,
        limit: Int64? = nil,
        sortBy: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortBy? = nil,
        sortOrder: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortOrder? = nil
    ) async throws(Okta.Failure) -> [Okta.UserFactorYubikeyOtpToken] {
        try await self.contract.api.v1.org.factors.yubikeyToken.tokens.list(
            OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery(
                after: after,
                expand: expand,
                filter: filter,
                forDownload: forDownload,
                limit: limit,
                sortBy: sortBy,
                sortOrder: sortOrder
            )
        )
    }

    public func create(
        _ query: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery,
        _ request: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.Create
    ) async throws(Okta.Failure) -> Okta.UserFactorYubikeyOtpToken {
        try await self.contract.api.v1.org.factors.yubikeyToken.tokens.create(query, request)
    }
}
