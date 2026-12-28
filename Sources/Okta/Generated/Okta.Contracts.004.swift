public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.BrandsStep.Pages.Error {
    public struct Customized: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.Error {
    public var customized: Okta.Path.Api.V1.BrandsStep.Pages.Error.Customized { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.Error.Customized {
    public func get() async throws(Okta.Failure) -> Okta.ErrorPage { try await self.contract.api.v1.brands.pages.error.customized.get(brandId: self.brandId).body }

    public func replace(pageContent: String? = nil, contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil) async throws(Okta.Failure) -> Okta.ErrorPage {
        try await self.contract.api.v1.brands.pages.error.customized.replace(
            brandId: self.brandId,
            OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Request.Replace(pageContent: pageContent, contentSecurityPolicySetting: contentSecurityPolicySetting)
        ).body
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.brands.pages.error.customized.delete(brandId: self.brandId) }

    public func getReply() async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Reply.GetHeaders, Okta.ErrorPage> {
        try await self.contract.api.v1.brands.pages.error.customized.get(brandId: self.brandId)
    }

    public func replaceReply(
        pageContent: String? = nil,
        contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Reply.ReplaceHeaders, Okta.ErrorPage> {
        try await self.contract.api.v1.brands.pages.error.customized.replace(
            brandId: self.brandId,
            OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Request.Replace(pageContent: pageContent, contentSecurityPolicySetting: contentSecurityPolicySetting)
        )
    }
}
