public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Logs: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var logs: Okta.Path.Api.V1.Logs { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Logs {
    public func list(
        since: String? = nil,
        until: String? = nil,
        after: String? = nil,
        filter: String? = nil,
        q: String? = nil,
        limit: Int64? = nil,
        sortOrder: OktaContracts4.Api.V1.Logs.Request.ListQuery.SortOrder? = nil
    ) async throws(Okta.Failure) -> [Okta.LogEvent] {
        try await self.contract.api.v1.logs.list(OktaContracts4.Api.V1.Logs.Request.ListQuery(since: since, until: until, after: after, filter: filter, q: q, limit: limit, sortOrder: sortOrder))
    }
}
