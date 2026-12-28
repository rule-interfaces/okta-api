public import Coder
public import IETF_RFC_3339
public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep {
    public struct CustomizationsStep: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let templateName: String
        package let customizationId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep {
    public func customizations(_ customizationId: String) -> Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep {
        .init(contract: contract, brandId: brandId, templateName: templateName, customizationId: customizationId)
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.CustomizationsStep {
    public func get() async throws(Okta.Failure) -> Okta.EmailCustomization {
        try await self.contract.api.v1.brands.templates.email.customizations.get(brandId: self.brandId, templateName: self.templateName, customizationId: self.customizationId)
    }

    public func replace(
        body: String,
        subject: String,
        language: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        isDefault: Bool? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        links: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Replace.Links? = nil
    ) async throws(Okta.Failure) -> Okta.EmailCustomization {
        try await self.contract.api.v1.brands.templates.email.customizations.replace(
            brandId: self.brandId,
            templateName: self.templateName,
            customizationId: self.customizationId,
            OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Replace(
                body: body,
                subject: subject,
                language: language,
                created: created,
                id: id,
                isDefault: isDefault,
                lastUpdated: lastUpdated,
                links: links
            )
        )
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.brands.templates.email.customizations.delete(brandId: self.brandId, templateName: self.templateName, customizationId: self.customizationId)
    }
}
