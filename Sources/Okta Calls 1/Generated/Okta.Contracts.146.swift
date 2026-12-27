public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org {
    public struct Captcha: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var captcha: Okta.Path.Api.V1.Org.Captcha { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Captcha {
    public func get() async throws(Okta.Failure) -> Okta.OrgCAPTCHASettings { try await self.contract.api.v1.org.captcha.get() }

    public func replace(
        captchaId: String? = nil,
        enabledPages: [OktaContracts4.Api.V1.Org.Captcha.Request.Replace.EnabledPages]? = nil,
        links: OktaContracts4.Api.V1.Org.Captcha.Request.Replace.Links? = nil
    ) async throws(Okta.Failure) -> Okta.OrgCAPTCHASettings {
        try await self.contract.api.v1.org.captcha.replace(OktaContracts4.Api.V1.Org.Captcha.Request.Replace(captchaId: captchaId, enabledPages: enabledPages, links: links))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.org.captcha.delete() }
}
