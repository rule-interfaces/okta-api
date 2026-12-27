public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1.BrandsStep.Templates {
    public struct Email: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Templates {
    public var email: Okta.Path.Api.V1.BrandsStep.Templates.Email { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Templates.Email {
    public func list(
        after: String? = nil,
        limit: Int64? = nil,
        expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery.Expand>? = nil
    ) async throws(Okta.Failure) -> [Okta.EmailTemplateResponse] {
        try await self.contract.api.v1.brands.templates.email.list(
            brandId: self.brandId,
            OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery(after: after, limit: limit, expand: expand)
        ).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int64? = nil,
        expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery.Expand>? = nil
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Templates.Email.Reply.ListHeaders, [Okta.EmailTemplateResponse]> {
        try await self.contract.api.v1.brands.templates.email.list(brandId: self.brandId, OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery(after: after, limit: limit, expand: expand))
    }
}
