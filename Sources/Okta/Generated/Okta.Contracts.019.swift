public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep {
    public struct Settings: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let templateName: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep {
    public var settings: Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.Settings { .init(contract: contract, brandId: brandId, templateName: templateName) }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.Settings {
    public func get() async throws(Okta.Failure) -> Okta.EmailSettingsResponse {
        try await self.contract.api.v1.brands.templates.email.settings.get(brandId: self.brandId, templateName: self.templateName)
    }

    public func replace(recipients: OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace.Recipients) async throws(Okta.Failure) -> Okta.EmailSettings {
        try await self.contract.api.v1.brands.templates.email.settings.replace(
            brandId: self.brandId,
            templateName: self.templateName,
            OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace(recipients: recipients)
        )
    }
}
