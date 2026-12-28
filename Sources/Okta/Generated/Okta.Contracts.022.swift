public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BrandsStep {
    public struct Themes: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep {
    public var themes: Okta.Path.Api.V1.BrandsStep.Themes { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Themes {
    public func list() async throws(Okta.Failure) -> [Okta.ThemeResponse] { try await self.contract.api.v1.brands.themes.list(brandId: self.brandId) }
}
