public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.BrandsStep.Pages.SignOut {
    public struct Customized: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignOut {
    public var customized: Okta.Path.Api.V1.BrandsStep.Pages.SignOut.Customized { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignOut.Customized {
    public func get() async throws(Okta.Failure) -> Okta.HostedPage { try await self.contract.api.v1.brands.pages.signOut.customized.get(brandId: self.brandId) }

    public func replace(type: OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace.TypeValue, url: String? = nil) async throws(Okta.Failure) -> Okta.HostedPage {
        try await self.contract.api.v1.brands.pages.signOut.customized.replace(brandId: self.brandId, OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace(type: type, url: url))
    }
}
