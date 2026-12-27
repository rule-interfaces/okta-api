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
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1.Dr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts3.Api.V1.Dr.Status.Reply.GetHeaders, OktaContracts3.Api.V1.Dr.Status.Reply.Get>
            func get(domain: String) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts3.Api.V1.Dr.Status.Reply.GetDomainHeaders, OktaContracts3.Api.V1.Dr.Status.Reply.GetDomain>
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Status: HTTP.Interface {}

extension OktaContracts3.Api.V1.Dr.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dr/status"
        HTTP.Target.Origin("https://drapp.yourOrgSubDomain.okta.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts3.Api.V1.Dr.Status.Reply.GetHeaders>, HTTP.Reply.JSON<OktaContracts3.Api.V1.Dr.Status.Reply.Get.Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts3.Api.V1.Dr.Status.Reply.GetHeaders.self), HTTP.Reply.JSON(OktaContracts3.Api.V1.Dr.Status.Reply.Get.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts3.Api.V1.Dr.Status.GetDomain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dr/status"
        \.domain
        HTTP.Target.Origin("https://drapp.yourOktaDomain.okta.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts3.Api.V1.Dr.Status.Reply.GetDomainHeaders>, HTTP.Reply.JSON<OktaContracts3.Api.V1.Dr.Status.Reply.GetDomain.Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts3.Api.V1.Dr.Status.Reply.GetDomainHeaders.self), HTTP.Reply.JSON(OktaContracts3.Api.V1.Dr.Status.Reply.GetDomain.coder)),
            or: Okta.Failure.refusal
        )
    }
}

extension OktaContracts3.Api.V1.Dr.Status {
    public enum Reply {}
}

extension OktaContracts3.Api.V1.Dr.Status.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: [Okta.DRStatusItem]?

        public init(status: [Okta.DRStatusItem]? = nil) {
            self.status = status
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Status.Reply {
    public struct GetDomainHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDomain: Hashable, Sendable, JSON.Coded {
        public var status: [Okta.DRStatusItem]?

        public init(status: [Okta.DRStatusItem]? = nil) {
            self.status = status
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Status.Reply.GetHeaders {
    public static var names: [String] { ["Link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts3.Api.V1.Dr.Status.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Status.Reply.GetDomainHeaders {
    public static var names: [String] { ["Link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts3.Api.V1.Dr.Status.Reply.GetDomainHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}
