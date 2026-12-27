public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts2.Api.V1.Brands.Pages.Error {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.GetHeaders, Okta.ErrorPage>
            func replace(
                brandId: String,
                _ request: OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Request.Replace
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.ReplaceHeaders, Okta.ErrorPage>
            func delete(brandId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "pages/error/preview"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.GetHeaders>, HTTP.Reply.JSON<Okta.ErrorPage.Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.GetHeaders.self), HTTP.Reply.JSON(Okta.ErrorPage.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        "pages/error/preview"
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.ReplaceHeaders>, HTTP.Reply.JSON<Okta.ErrorPage.Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Okta.ErrorPage.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/brands"
        \.brandId
        "pages/error/preview"
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("pageContent")
        public var pageContent: String?
        @Named("contentSecurityPolicySetting")
        public var contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting?

        public init(pageContent: String? = nil, contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil) {
            self.pageContent = pageContent
            self.contentSecurityPolicySetting = contentSecurityPolicySetting
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview {
    public enum Reply {}
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.ReplaceHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
