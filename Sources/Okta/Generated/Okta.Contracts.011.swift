public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn {
    public struct WidgetVersions: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn {
    public var widgetVersions: Okta.Path.Api.V1.BrandsStep.Pages.SignIn.WidgetVersions { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn.WidgetVersions {
    public func list() async throws(Okta.Failure) -> [String] { try await self.contract.api.v1.brands.pages.signIn.widgetVersions.list(brandId: self.brandId) }
}
