public import Coder
public import IETF_RFC_3339
public import JSON
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Templates {
    public struct Sms: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Templates {
    public var sms: Okta.Path.Api.V1.Templates.Sms { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Templates.Sms {
    public func list(templateType: String? = nil) async throws(Okta.Failure) -> [Okta.SmsTemplate] {
        try await self.contract.api.v1.templates.sms.list(OktaContracts5.Api.V1.Templates.Sms.Request.ListQuery(templateType: templateType))
    }

    public func create(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        template: String? = nil,
        translations: JSON? = nil,
        type: String? = nil
    ) async throws(Okta.Failure) -> Okta.SmsTemplate {
        try await self.contract.api.v1.templates.sms.create(
            OktaContracts5.Api.V1.Templates.Sms.Request.Create(created: created, id: id, lastUpdated: lastUpdated, name: name, template: template, translations: translations, type: type)
        )
    }
}
