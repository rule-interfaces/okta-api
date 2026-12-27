public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct Brands: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var brands: Okta.Path.Api.V1.Brands { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Brands {
    public func list(
        expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Request.ListQuery.Expand>? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        q: String? = nil
    ) async throws(Okta.Failure) -> [Okta.BrandWithEmbedded] {
        try await self.contract.api.v1.brands.list(OktaContracts2.Api.V1.Brands.Request.ListQuery(expand: expand, after: after, limit: limit, q: q))
    }

    public func create(name: String) async throws(Okta.Failure) -> Okta.Brand { try await self.contract.api.v1.brands.create(OktaContracts2.Api.V1.Brands.Request.Create(name: name)) }
}
