public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Policies: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var policies: Okta.Path.Api.V1.Policies { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Policies {
    public func list(
        type: OktaContracts4.Api.V1.Policies.Request.ListQuery.TypeValue,
        status: String? = nil,
        q: String? = nil,
        expand: String? = nil,
        sortBy: String? = nil,
        limit: String? = nil,
        resourceId: String? = nil,
        after: String? = nil
    ) async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Policies.Reply.List] {
        try await self.contract.api.v1.policies.list(
            OktaContracts4.Api.V1.Policies.Request.ListQuery(type: type, status: status, q: q, expand: expand, sortBy: sortBy, limit: limit, resourceId: resourceId, after: after)
        )
    }

    public func create(
        _ query: OktaContracts4.Api.V1.Policies.Request.CreateQuery,
        _ request: OktaContracts4.Api.V1.Policies.Request.CreateBody
    ) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Create {
        try await self.contract.api.v1.policies.create(query, request)
    }
}
