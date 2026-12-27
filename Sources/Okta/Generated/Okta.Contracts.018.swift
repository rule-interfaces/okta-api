public import Okta_Calls_1
import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.DefaultContent {
    public struct Preview: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let templateName: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.DefaultContent {
    public var preview: Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.DefaultContent.Preview { .init(contract: contract, brandId: brandId, templateName: templateName) }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.DefaultContent.Preview {
    public func get(language: String? = nil) async throws(Okta.Failure) -> Okta.EmailPreview {
        try await self.contract.api.v1.brands.templates.email.defaultContent.preview.get(
            brandId: self.brandId,
            templateName: self.templateName,
            OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview.Request.GetQuery(language: language)
        )
    }
}
