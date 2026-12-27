public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.BrandsStep.Pages.Error {
    public struct Preview: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.Error {
    public var preview: Okta.Path.Api.V1.BrandsStep.Pages.Error.Preview { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.Error.Preview {
    public func get() async throws(Okta.Failure) -> Okta.ErrorPage { try await self.contract.api.v1.brands.pages.error.preview.get(brandId: self.brandId).body }

    public func replace(pageContent: String? = nil, contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil) async throws(Okta.Failure) -> Okta.ErrorPage {
        try await self.contract.api.v1.brands.pages.error.preview.replace(
            brandId: self.brandId,
            OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Request.Replace(pageContent: pageContent, contentSecurityPolicySetting: contentSecurityPolicySetting)
        ).body
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.brands.pages.error.preview.delete(brandId: self.brandId) }

    public func getReply() async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.GetHeaders, Okta.ErrorPage> {
        try await self.contract.api.v1.brands.pages.error.preview.get(brandId: self.brandId)
    }

    public func replaceReply(
        pageContent: String? = nil,
        contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.ReplaceHeaders, Okta.ErrorPage> {
        try await self.contract.api.v1.brands.pages.error.preview.replace(
            brandId: self.brandId,
            OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Request.Replace(pageContent: pageContent, contentSecurityPolicySetting: contentSecurityPolicySetting)
        )
    }
}
