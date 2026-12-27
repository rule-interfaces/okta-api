public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Apps: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var apps: Okta.Path.Api.V1.Apps { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Apps {
    public func list(
        q: String? = nil,
        after: String? = nil,
        useOptimization: Bool? = nil,
        alwaysIncludeVpnSettings: Bool? = nil,
        limit: Int32? = nil,
        filter: String? = nil,
        expand: String? = nil,
        includeNonDeleted: Bool? = nil
    ) async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Apps.Reply.List] {
        try await self.contract.api.v1.apps.list(
            OktaContracts1.Api.V1.Apps.Request.ListQuery(
                q: q,
                after: after,
                useOptimization: useOptimization,
                alwaysIncludeVpnSettings: alwaysIncludeVpnSettings,
                limit: limit,
                filter: filter,
                expand: expand,
                includeNonDeleted: includeNonDeleted
            )
        )
    }

    public func create(
        _ query: OktaContracts1.Api.V1.Apps.Request.CreateQuery,
        _ headers: OktaContracts1.Api.V1.Apps.Request.CreateHeaders,
        _ request: OktaContracts1.Api.V1.Apps.Request.CreateBody
    ) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Reply.Create {
        try await self.contract.api.v1.apps.create(query, headers, request)
    }
}
