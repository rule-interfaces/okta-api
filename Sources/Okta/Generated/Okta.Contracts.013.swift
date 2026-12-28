public import Okta_Calls_1

extension Okta.Path.Api.V1.BrandsStep {
    public struct Templates: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep {
    public var templates: Okta.Path.Api.V1.BrandsStep.Templates { .init(contract: contract, brandId: brandId) }
}
