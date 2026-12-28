public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.BrandsStep.Pages.Error {
    public struct Default: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.Error {
    public var `default`: Okta.Path.Api.V1.BrandsStep.Pages.Error.Default { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.Error.Default {
    public func get() async throws(Okta.Failure) -> Okta.ErrorPage { try await self.contract.api.v1.brands.pages.error.`default`.get(brandId: self.brandId) }
}
