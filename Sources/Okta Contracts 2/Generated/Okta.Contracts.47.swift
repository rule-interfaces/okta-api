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
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands.Templates.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customizations: Customizations.Interface, Sendable {
        public protocol Interface {
            var preview: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Preview { get }
            func list(
                brandId: String,
                templateName: String,
                _ query: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.ListQuery
            ) async throws(Okta.Failure) -> [Okta.EmailCustomization]
            func create(
                brandId: String,
                templateName: String,
                _ request: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Create
            ) async throws(Okta.Failure) -> Okta.EmailCustomization
            func delete(brandId: String, templateName: String) async throws(Okta.Failure)
            func get(brandId: String, templateName: String, customizationId: String) async throws(Okta.Failure) -> Okta.EmailCustomization
            func replace(
                brandId: String,
                templateName: String,
                customizationId: String,
                _ request: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Replace
            ) async throws(Okta.Failure) -> Okta.EmailCustomization
            func delete(brandId: String, templateName: String, customizationId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "customizations"
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.ListQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "customizations"
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.DeleteBrandIdTemplateName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "customizations"
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "customizations"
        \.customizationId
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "customizations"
        \.customizationId
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.DeleteBrandIdTemplateNameCustomizationId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "customizations"
        \.customizationId
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var subject: String
        public var language: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Create.Links?

        public init(
            body: String,
            subject: String,
            language: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Create.Links? = nil
        ) {
            self.body = body
            self.subject = subject
            self.language = language
            self.created = created
            self.id = id
            self.isDefault = isDefault
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var subject: String
        public var language: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Replace.Links?

        public init(
            body: String,
            subject: String,
            language: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            isDefault: Bool? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Replace.Links? = nil
        ) {
            self.body = body
            self.subject = subject
            self.language = language
            self.created = created
            self.id = id
            self.isDefault = isDefault
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?
        public var template: Okta.HrefObject?
        public var preview: Okta.HrefObject?
        public var test: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil, template: Okta.HrefObject? = nil, preview: Okta.HrefObject? = nil, test: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.template = template
            self.preview = preview
            self.test = test
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?
        public var template: Okta.HrefObject?
        public var preview: Okta.HrefObject?
        public var test: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil, template: Okta.HrefObject? = nil, preview: Okta.HrefObject? = nil, test: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.template = template
            self.preview = preview
            self.test = test
        }
    }
}
