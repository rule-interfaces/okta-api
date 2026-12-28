public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BrandsStep {
    public struct WellKnownUris: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep {
    public var wellKnownUris: Okta.Path.Api.V1.BrandsStep.WellKnownUris { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.WellKnownUris {
    public func get(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery.Expand>? = nil) async throws(Okta.Failure) -> Okta.WellKnownURIsRoot {
        try await self.contract.api.v1.brands.wellKnownUris.get(brandId: self.brandId, OktaContracts2.Api.V1.Brands.WellKnownUris.Request.GetBrandIdQuery(expand: expand))
    }
}
