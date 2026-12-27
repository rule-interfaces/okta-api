import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts2.Api.V1.Brands.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var customizations: OktaContracts2.Api.V1.Brands.Templates.Email.Customizations { get }
            var defaultContent: OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent { get }
            var settings: OktaContracts2.Api.V1.Brands.Templates.Email.Settings { get }
            func list(
                brandId: String,
                _ query: OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Templates.Email.Reply.ListHeaders, [Okta.EmailTemplateResponse]>
            func get(brandId: String, templateName: String, _ query: OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery) async throws(Okta.Failure) -> Okta.EmailTemplateResponse
            func test(brandId: String, templateName: String, _ query: OktaContracts2.Api.V1.Brands.Templates.Email.Request.TestQuery) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Templates.Email.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "templates/email"
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts2.Api.V1.Brands.Templates.Email.Reply.ListHeaders>, HTTP.Reply.JSON<[Okta.EmailTemplateResponse].Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts2.Api.V1.Brands.Templates.Email.Reply.ListHeaders.self), HTTP.Reply.JSON([Okta.EmailTemplateResponse].coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Test: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "test"
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Templates.Email.Request.TestQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery.Expand>?

        public init(after: String? = nil, limit: Int64? = nil, expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery.Expand>? = nil) {
            self.after = after
            self.limit = limit
            self.expand = expand
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery.Expand>?

        public init(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery.Expand>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestQuery: Hashable, Sendable, Form.Coded {
        public var language: String?

        public init(language: String? = nil) {
            self.language = language
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email {
    public enum Reply {}
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Request.ListQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case settings
        case customizationCount
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Reply.ListHeaders {
    public static var names: [String] { ["Link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Request.GetQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case settings
        case customizationCount
    }
}
