public import Okta_Calls_1

extension Okta.Path.Api.V1.BrandsStep.Pages {
    public struct SignOut: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages {
    public var signOut: Okta.Path.Api.V1.BrandsStep.Pages.SignOut { .init(contract: contract, brandId: brandId) }
}
