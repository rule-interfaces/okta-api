public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.BrandsStep.ThemesStep {
    public struct BackgroundImage: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let themeId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.ThemesStep {
    public var backgroundImage: Okta.Path.Api.V1.BrandsStep.ThemesStep.BackgroundImage { .init(contract: contract, brandId: brandId, themeId: themeId) }
}

extension Okta.Path.Api.V1.BrandsStep.ThemesStep.BackgroundImage {
    public func create(file: HTTP.Body.Multipart.File) async throws(Okta.Failure) -> Okta.ImageUploadResponse {
        try await self.contract.api.v1.brands.themes.backgroundImage.create(
            brandId: self.brandId,
            themeId: self.themeId,
            OktaContracts2.Api.V1.Brands.Themes.BackgroundImage.Request.Create(file: file)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.brands.themes.backgroundImage.delete(brandId: self.brandId, themeId: self.themeId) }
}
