public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Pages {
    public struct Error: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages {
    public var error: Okta.Path.Api.V1.BrandsStep.Pages.Error { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.Error {
    public func get(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery.Expand>? = nil) async throws(Okta.Failure) -> Okta.PageRoot {
        try await self.contract.api.v1.brands.pages.error.get(brandId: self.brandId, OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery(expand: expand))
    }
}
