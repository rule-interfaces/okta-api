public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BrandsStep.Templates {
    public struct EmailStep: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
        package let templateName: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates {
    public func email(_ templateName: String) -> Okta.Path.Api.V1.BrandsStep.Templates.EmailStep { .init(contract: contract, brandId: brandId, templateName: templateName) }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.EmailStep {
    public func get(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery.Expand>? = nil) async throws(Okta.Failure) -> Okta.EmailTemplateResponse {
        try await self.contract.api.v1.brands.templates.email.get(brandId: self.brandId, templateName: self.templateName, OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery(expand: expand))
    }

    public func test(language: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.brands.templates.email.test(
            brandId: self.brandId,
            templateName: self.templateName,
            OktaContracts2.Api.V1.Brands.Templates.Email.Request.TestQuery(language: language)
        )
    }
}
