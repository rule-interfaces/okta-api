import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var groups: Okta.Path.Api.V1.Groups { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Groups {
    public func list(
        search: String? = nil,
        filter: String? = nil,
        q: String? = nil,
        after: String? = nil,
        limit: Int32? = nil,
        expand: String? = nil,
        sortBy: String? = nil,
        sortOrder: String? = nil
    ) async throws(Okta.Failure) -> [Okta.Group] {
        try await self.contract.api.v1.groups.list(
            OktaContracts3.Api.V1.Groups.Request.ListQuery(search: search, filter: filter, q: q, after: after, limit: limit, expand: expand, sortBy: sortBy, sortOrder: sortOrder)
        )
    }

    public func create(profile: Okta.OktaUserGroupProfile? = nil) async throws(Okta.Failure) -> Okta.Group {
        try await self.contract.api.v1.groups.create(OktaContracts3.Api.V1.Groups.Request.Create(profile: profile))
    }
}
