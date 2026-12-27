public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct BrandsStep: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1 {
    public func brands(_ brandId: String) -> Okta.Path.Api.V1.BrandsStep { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep {
    public func get(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Request.GetQuery.Expand>? = nil) async throws(Okta.Failure) -> Okta.BrandWithEmbedded {
        try await self.contract.api.v1.brands.get(brandId: self.brandId, OktaContracts2.Api.V1.Brands.Request.GetQuery(expand: expand))
    }

    public func replace(
        name: String,
        agreeToCustomPrivacyPolicy: Bool? = nil,
        customPrivacyPolicyUrl: String? = nil,
        defaultApp: Okta.DefaultApp? = nil,
        emailDomainId: String? = nil,
        locale: String? = nil,
        removePoweredByOkta: Bool? = nil
    ) async throws(Okta.Failure) -> Okta.Brand {
        try await self.contract.api.v1.brands.replace(
            brandId: self.brandId,
            OktaContracts2.Api.V1.Brands.Request.Replace(
                name: name,
                agreeToCustomPrivacyPolicy: agreeToCustomPrivacyPolicy,
                customPrivacyPolicyUrl: customPrivacyPolicyUrl,
                defaultApp: defaultApp,
                emailDomainId: emailDomainId,
                locale: locale,
                removePoweredByOkta: removePoweredByOkta
            )
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.brands.delete(brandId: self.brandId) }
}
