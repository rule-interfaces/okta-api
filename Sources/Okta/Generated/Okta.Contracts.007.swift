public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Pages {
    public struct SignIn: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages {
    public var signIn: Okta.Path.Api.V1.BrandsStep.Pages.SignIn { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn {
    public func get(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Pages.SignIn.Request.GetQuery.Expand>? = nil) async throws(Okta.Failure) -> Okta.PageRoot {
        try await self.contract.api.v1.brands.pages.signIn.get(brandId: self.brandId, OktaContracts2.Api.V1.Brands.Pages.SignIn.Request.GetQuery(expand: expand))
    }
}
