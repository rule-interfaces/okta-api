public import Coder
public import IETF_RFC_3339
public import JSON
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Templates {
    public struct SmsStep: Sendable {
        package let contract: OktaContracts.API
        package let templateId: String
    }
}

extension Okta.Path.Api.V1.Templates {
    public func sms(_ templateId: String) -> Okta.Path.Api.V1.Templates.SmsStep { .init(contract: contract, templateId: templateId) }
}

extension Okta.Path.Api.V1.Templates.SmsStep {
    public func get() async throws(Okta.Failure) -> Okta.SmsTemplate { try await self.contract.api.v1.templates.sms.get(templateId: self.templateId) }

    public func update(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        template: String? = nil,
        translations: JSON? = nil,
        type: String? = nil
    ) async throws(Okta.Failure) -> Okta.SmsTemplate {
        try await self.contract.api.v1.templates.sms.update(
            templateId: self.templateId,
            OktaContracts5.Api.V1.Templates.Sms.Request.Update(created: created, id: id, lastUpdated: lastUpdated, name: name, template: template, translations: translations, type: type)
        )
    }

    public func replace(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        template: String? = nil,
        translations: JSON? = nil,
        type: String? = nil
    ) async throws(Okta.Failure) -> Okta.SmsTemplate {
        try await self.contract.api.v1.templates.sms.replace(
            templateId: self.templateId,
            OktaContracts5.Api.V1.Templates.Sms.Request.Replace(created: created, id: id, lastUpdated: lastUpdated, name: name, template: template, translations: translations, type: type)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.templates.sms.delete(templateId: self.templateId) }
}
