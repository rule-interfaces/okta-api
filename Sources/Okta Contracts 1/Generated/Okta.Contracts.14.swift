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
public import Okta_Types_2

extension OktaContracts1.Api.V1.Apps.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Csrs: Csrs.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle { get }
            func list(appId: String) async throws(Okta.Failure) -> [Okta.Csr]
            func create(
                appId: String,
                _ request: OktaContracts1.Api.V1.Apps.Credentials.Csrs.Request.Create
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.CreateHeaders, Okta.Csr>
            func get(appId: String, csrId: String) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.GetHeaders, Okta.Csr>
            func delete(appId: String, csrId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/csrs"
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/csrs"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.CreateHeaders>, HTTP.Reply.JSON<Okta.Csr.Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.CreateHeaders.self), HTTP.Reply.JSON(Okta.Csr.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/csrs"
        \.csrId
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.GetHeaders>, HTTP.Reply.JSON<Okta.Csr.Codec>>, Okta.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.GetHeaders.self), HTTP.Reply.JSON(Okta.Csr.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "credentials/csrs"
        \.csrId
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var subject: Okta.CsrMetadataSubject?
        @Named("subjectAltNames")
        public var subjectAltNames: Okta.CsrMetadataSubjectAltNames?

        public init(subject: Okta.CsrMetadataSubject? = nil, subjectAltNames: Okta.CsrMetadataSubjectAltNames? = nil) {
            self.subject = subject
            self.subjectAltNames = subjectAltNames
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentTransferEncoding: String?

        public init(contentTransferEncoding: String? = nil) {
            self.contentTransferEncoding = contentTransferEncoding
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentTransferEncoding: String?

        public init(contentTransferEncoding: String? = nil) {
            self.contentTransferEncoding = contentTransferEncoding
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.CreateHeaders {
    public static var names: [String] { ["Content-Transfer-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentTransferEncoding: values.contentTransferEncoding)
    }

    public var values: Values { .init(contentTransferEncoding: contentTransferEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Transfer-Encoding")
        public var contentTransferEncoding: String?

        public init(contentTransferEncoding: String? = nil) {
            self.contentTransferEncoding = contentTransferEncoding
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.GetHeaders {
    public static var names: [String] { ["Content-Transfer-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentTransferEncoding: values.contentTransferEncoding)
    }

    public var values: Values { .init(contentTransferEncoding: contentTransferEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Transfer-Encoding")
        public var contentTransferEncoding: String?

        public init(contentTransferEncoding: String? = nil) {
            self.contentTransferEncoding = contentTransferEncoding
        }
    }
}
