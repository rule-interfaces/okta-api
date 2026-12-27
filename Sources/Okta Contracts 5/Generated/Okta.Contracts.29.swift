public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sms: Sms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts5.Api.V1.Templates.Sms.Request.ListQuery) async throws(Okta.Failure) -> [Okta.SmsTemplate]
            func create(_ request: OktaContracts5.Api.V1.Templates.Sms.Request.Create) async throws(Okta.Failure) -> Okta.SmsTemplate
            func get(templateId: String) async throws(Okta.Failure) -> Okta.SmsTemplate
            func update(templateId: String, _ request: OktaContracts5.Api.V1.Templates.Sms.Request.Update) async throws(Okta.Failure) -> Okta.SmsTemplate
            func replace(templateId: String, _ request: OktaContracts5.Api.V1.Templates.Sms.Request.Replace) async throws(Okta.Failure) -> Okta.SmsTemplate
            func delete(templateId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Templates.Sms: HTTP.Interface {}

extension OktaContracts5.Api.V1.Templates.Sms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/templates/sms"
        HTTP.Query.form(OktaContracts5.Api.V1.Templates.Sms.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/templates/sms"
        HTTP.Body.json(OktaContracts5.Api.V1.Templates.Sms.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/templates/sms"
        \.templateId
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/templates/sms"
        \.templateId
        HTTP.Body.json(OktaContracts5.Api.V1.Templates.Sms.Request.Update.self)
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/templates/sms"
        \.templateId
        HTTP.Body.json(OktaContracts5.Api.V1.Templates.Sms.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/templates/sms"
        \.templateId
    }
}

extension OktaContracts5.Api.V1.Templates.Sms {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Templates.Sms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("templateType")
        public var templateType: String?

        public init(templateType: String? = nil) {
            self.templateType = templateType
        }
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var template: String?
        public var translations: JSON?
        public var type: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            template: String? = nil,
            translations: JSON? = nil,
            type: String? = nil
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.template = template
            self.translations = translations
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var template: String?
        public var translations: JSON?
        public var type: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            template: String? = nil,
            translations: JSON? = nil,
            type: String? = nil
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.template = template
            self.translations = translations
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.Templates.Sms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var template: String?
        public var translations: JSON?
        public var type: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            template: String? = nil,
            translations: JSON? = nil,
            type: String? = nil
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.template = template
            self.translations = translations
            self.type = type
        }
    }
}
