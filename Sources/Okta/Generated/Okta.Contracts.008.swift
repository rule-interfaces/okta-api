public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn {
    public struct Default: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn {
    public var `default`: Okta.Path.Api.V1.BrandsStep.Pages.SignIn.Default { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn.Default {
    public func get() async throws(Okta.Failure) -> Okta.SignInPage { try await self.contract.api.v1.brands.pages.signIn.`default`.get(brandId: self.brandId) }
}
