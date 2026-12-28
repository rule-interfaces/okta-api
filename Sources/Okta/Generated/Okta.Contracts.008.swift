public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn {
    public struct Customized: Sendable {
        package let contract: OktaContracts.API
        package let brandId: String
    }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn {
    public var customized: Okta.Path.Api.V1.BrandsStep.Pages.SignIn.Customized { .init(contract: contract, brandId: brandId) }
}

extension Okta.Path.Api.V1.BrandsStep.Pages.SignIn.Customized {
    public func get() async throws(Okta.Failure) -> Okta.SignInPage { try await self.contract.api.v1.brands.pages.signIn.customized.get(brandId: self.brandId).body }

    public func replace(
        pageContent: String? = nil,
        contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil,
        widgetConfiguration: Okta.WidgetConfiguration? = nil,
        widgetCustomizations: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations? = nil,
        widgetVersion: String? = nil
    ) async throws(Okta.Failure) -> Okta.SignInPage {
        try await self.contract.api.v1.brands.pages.signIn.customized.replace(
            brandId: self.brandId,
            Self.replaceRequest(
                pageContent: pageContent,
                contentSecurityPolicySetting: contentSecurityPolicySetting,
                widgetConfiguration: widgetConfiguration,
                widgetCustomizations: widgetCustomizations,
                widgetVersion: widgetVersion
            )
        ).body
    }

    @inline(never)
    private static func replaceRequest(
        pageContent: String? = nil,
        contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil,
        widgetConfiguration: Okta.WidgetConfiguration? = nil,
        widgetCustomizations: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations? = nil,
        widgetVersion: String? = nil
    ) -> OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace {
        OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace(
            pageContent: pageContent,
            contentSecurityPolicySetting: contentSecurityPolicySetting,
            widgetConfiguration: widgetConfiguration,
            widgetCustomizations: widgetCustomizations,
            widgetVersion: widgetVersion
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.brands.pages.signIn.customized.delete(brandId: self.brandId) }

    public func getReply() async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.GetHeaders, Okta.SignInPage> {
        try await self.contract.api.v1.brands.pages.signIn.customized.get(brandId: self.brandId)
    }

    public func replaceReply(
        pageContent: String? = nil,
        contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil,
        widgetConfiguration: Okta.WidgetConfiguration? = nil,
        widgetCustomizations: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations? = nil,
        widgetVersion: String? = nil
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.ReplaceHeaders, Okta.SignInPage> {
        try await self.contract.api.v1.brands.pages.signIn.customized.replace(
            brandId: self.brandId,
            Self.replaceReplyRequest(
                pageContent: pageContent,
                contentSecurityPolicySetting: contentSecurityPolicySetting,
                widgetConfiguration: widgetConfiguration,
                widgetCustomizations: widgetCustomizations,
                widgetVersion: widgetVersion
            )
        )
    }

    @inline(never)
    private static func replaceReplyRequest(
        pageContent: String? = nil,
        contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil,
        widgetConfiguration: Okta.WidgetConfiguration? = nil,
        widgetCustomizations: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations? = nil,
        widgetVersion: String? = nil
    ) -> OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace {
        OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace(
            pageContent: pageContent,
            contentSecurityPolicySetting: contentSecurityPolicySetting,
            widgetConfiguration: widgetConfiguration,
            widgetCustomizations: widgetCustomizations,
            widgetVersion: widgetVersion
        )
    }
}
