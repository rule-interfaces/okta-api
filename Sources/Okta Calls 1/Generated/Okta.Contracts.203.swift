public import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var users: Okta.Path.Api.V1.Users { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Users {
    public func list(
        search: String? = nil,
        filter: String? = nil,
        q: String? = nil,
        after: String? = nil,
        limit: Int32? = nil,
        sortBy: String? = nil,
        sortOrder: String? = nil,
        fields: String? = nil,
        expand: String? = nil
    ) async throws(Okta.Failure) -> [Okta.User] {
        try await self.contract.api.v1.users.list(
            OktaContracts5.Api.V1.Users.Request.ListQuery(search: search, filter: filter, q: q, after: after, limit: limit, sortBy: sortBy, sortOrder: sortOrder, fields: fields, expand: expand)
        )
    }

    public func create(_ query: OktaContracts5.Api.V1.Users.Request.CreateQuery, _ request: OktaContracts5.Api.V1.Users.Request.Create) async throws(Okta.Failure) -> Okta.User {
        try await self.contract.api.v1.users.create(query, request)
    }
}
