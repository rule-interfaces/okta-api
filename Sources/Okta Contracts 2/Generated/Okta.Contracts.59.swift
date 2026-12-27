import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Brands: Brands.Interface, Sendable {
        public protocol Interface {
            var domains: OktaContracts2.Api.V1.Brands.Domains { get }
            var pages: OktaContracts2.Api.V1.Brands.Pages { get }
            var templates: OktaContracts2.Api.V1.Brands.Templates { get }
            var themes: OktaContracts2.Api.V1.Brands.Themes { get }
            var wellKnownUris: OktaContracts2.Api.V1.Brands.WellKnownUris { get }
            func list(_ query: OktaContracts2.Api.V1.Brands.Request.ListQuery) async throws(Okta.Failure) -> [Okta.BrandWithEmbedded]
            func create(_ request: OktaContracts2.Api.V1.Brands.Request.Create) async throws(Okta.Failure) -> Okta.Brand
            func get(brandId: String, _ query: OktaContracts2.Api.V1.Brands.Request.GetQuery) async throws(Okta.Failure) -> Okta.BrandWithEmbedded
            func replace(brandId: String, _ request: OktaContracts2.Api.V1.Brands.Request.Replace) async throws(Okta.Failure) -> Okta.Brand
            func delete(brandId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Brands: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Request.ListQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/brands"
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Request.GetQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/brands"
        \.brandId
    }
}

extension OktaContracts2.Api.V1.Brands {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Request.ListQuery.Expand>?
        public var after: String?
        public var limit: Int64?
        public var q: String?

        public init(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Request.ListQuery.Expand>? = nil, after: String? = nil, limit: Int64? = nil, q: String? = nil) {
            self.expand = expand
            self.after = after
            self.limit = limit
            self.q = q
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Request.GetQuery.Expand>?

        public init(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Request.GetQuery.Expand>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("agreeToCustomPrivacyPolicy")
        public var agreeToCustomPrivacyPolicy: Bool?
        @Named("customPrivacyPolicyUrl")
        public var customPrivacyPolicyUrl: String?
        @Named("defaultApp")
        public var defaultApp: Okta.DefaultApp?
        @Named("emailDomainId")
        public var emailDomainId: String?
        public var locale: String?
        @Named("removePoweredByOkta")
        public var removePoweredByOkta: Bool?

        public init(
            name: String,
            agreeToCustomPrivacyPolicy: Bool? = nil,
            customPrivacyPolicyUrl: String? = nil,
            defaultApp: Okta.DefaultApp? = nil,
            emailDomainId: String? = nil,
            locale: String? = nil,
            removePoweredByOkta: Bool? = nil
        ) {
            self.name = name
            self.agreeToCustomPrivacyPolicy = agreeToCustomPrivacyPolicy
            self.customPrivacyPolicyUrl = customPrivacyPolicyUrl
            self.defaultApp = defaultApp
            self.emailDomainId = emailDomainId
            self.locale = locale
            self.removePoweredByOkta = removePoweredByOkta
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Request.ListQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.Brands.Request.ListQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case themes
        case domains
        case emailDomain
    }
}

extension OktaContracts2.Api.V1.Brands.Request.GetQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.Brands.Request.GetQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case themes
        case domains
        case emailDomain
    }
}
