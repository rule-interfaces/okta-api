public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep {
    public struct ThemesStep: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let themeId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep {
    public func themes(_ themeId: String) -> Okta.Path.Api.V1.BrandsStep.ThemesStep { .init(contract: contract, brandId: brandId, themeId: themeId) }
}

extension Okta.Path.Api.V1.BrandsStep.ThemesStep {
    public func get() async throws(Okta.Failure) -> Okta.ThemeResponse { try await self.contract.api.v1.brands.themes.get(brandId: self.brandId, themeId: self.themeId) }

    public func replace(
        emailTemplateTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EmailTemplateTouchPointVariant,
        endUserDashboardTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EndUserDashboardTouchPointVariant,
        errorPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.ErrorPageTouchPointVariant,
        primaryColorHex: String,
        secondaryColorHex: String,
        signInPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.SignInPageTouchPointVariant,
        loadingPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.LoadingPageTouchPointVariant? = nil,
        primaryColorContrastHex: String? = nil,
        secondaryColorContrastHex: String? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.ThemeResponse {
        try await self.contract.api.v1.brands.themes.replace(
            brandId: self.brandId,
            themeId: self.themeId,
            OktaContracts2.Api.V1.Brands.Themes.Request.Replace(
                emailTemplateTouchPointVariant: emailTemplateTouchPointVariant,
                endUserDashboardTouchPointVariant: endUserDashboardTouchPointVariant,
                errorPageTouchPointVariant: errorPageTouchPointVariant,
                primaryColorHex: primaryColorHex,
                secondaryColorHex: secondaryColorHex,
                signInPageTouchPointVariant: signInPageTouchPointVariant,
                loadingPageTouchPointVariant: loadingPageTouchPointVariant,
                primaryColorContrastHex: primaryColorContrastHex,
                secondaryColorContrastHex: secondaryColorContrastHex,
                links: links
            )
        )
    }
}
