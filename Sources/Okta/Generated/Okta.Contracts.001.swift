public import Okta_Calls_1

extension Okta.Path.Api.V1.BrandsStep {
    public struct Pages: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep {
    public var pages: Okta.Path.Api.V1.BrandsStep.Pages { .init(contract: contract, brandId: brandId) }
}
