public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep {
    public struct Preview: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let templateName: String
        package let customizationId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep {
    public var preview: Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep.Preview {
        .init(contract: contract, brandId: brandId, templateName: templateName, customizationId: customizationId)
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep.Preview {
    public func get() async throws(Okta.Failure) -> Okta.EmailPreview {
        try await self.contract.api.v1.brands.templates.email.customizations.preview.get(brandId: self.brandId, templateName: self.templateName, customizationId: self.customizationId)
    }
}
