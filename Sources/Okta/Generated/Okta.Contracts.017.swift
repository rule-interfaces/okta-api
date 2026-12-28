public import Coder
public import IETF_RFC_3339
public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep {
    public struct Customizations: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let templateName: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep {
    public var customizations: Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.Customizations { .init(contract: contract, brandId: brandId, templateName: templateName) }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep.Customizations {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(Okta.Failure) -> [Okta.EmailCustomization] {
        try await self.contract.api.v1.brands.templates.email.customizations.list(
            brandId: self.brandId,
            templateName: self.templateName,
            OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.ListQuery(after: after, limit: limit)
        )
    }

    public func create(
        body: String,
        subject: String,
        language: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        isDefault: Bool? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        links: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Create.Links? = nil
    ) async throws(Okta.Failure) -> Okta.EmailCustomization {
        try await self.contract.api.v1.brands.templates.email.customizations.create(
            brandId: self.brandId,
            templateName: self.templateName,
            OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Create(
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

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.brands.templates.email.customizations.delete(brandId: self.brandId, templateName: self.templateName) }
}
