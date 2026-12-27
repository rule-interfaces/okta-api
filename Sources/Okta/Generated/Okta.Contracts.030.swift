public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct CaptchasStep: Sendable {
        package let contract: OktaContracts.API
        package let captchaId: String
    }
}

extension Okta.Path.Api.V1 {
    public func captchas(_ captchaId: String) -> Okta.Path.Api.V1.CaptchasStep { .init(contract: contract, captchaId: captchaId) }
}

extension Okta.Path.Api.V1.CaptchasStep {
    public func get() async throws(Okta.Failure) -> Okta.CAPTCHAInstance { try await self.contract.api.v1.captchas.get(captchaId: self.captchaId) }

    public func update(
        id: String? = nil,
        name: String? = nil,
        secretKey: String? = nil,
        siteKey: String? = nil,
        type: OktaContracts2.Api.V1.Captchas.Request.Update.TypeValue? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.CAPTCHAInstance {
        try await self.contract.api.v1.captchas.update(
            captchaId: self.captchaId,
            OktaContracts2.Api.V1.Captchas.Request.Update(id: id, name: name, secretKey: secretKey, siteKey: siteKey, type: type, links: links)
        )
    }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        secretKey: String? = nil,
        siteKey: String? = nil,
        type: OktaContracts2.Api.V1.Captchas.Request.Replace.TypeValue? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.CAPTCHAInstance {
        try await self.contract.api.v1.captchas.replace(
            captchaId: self.captchaId,
            OktaContracts2.Api.V1.Captchas.Request.Replace(id: id, name: name, secretKey: secretKey, siteKey: siteKey, type: type, links: links)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.captchas.delete(captchaId: self.captchaId) }
}
