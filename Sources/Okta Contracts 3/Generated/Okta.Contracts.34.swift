public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts3.Api.V1.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: OktaContracts3.Api.V1.Groups.Apps.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts3.Api.V1.Groups.Apps.Reply.List]
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Apps: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/groups/rules/{}")
        "api/v1/groups"
        \.groupId
        "apps"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Apps.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Apps {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?

        public init(after: String? = nil, limit: Int32? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Apps {
    public enum Reply {}
}

extension OktaContracts3.Api.V1.Groups.Apps.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case autoLoginApplication(Okta.AutoLoginApplication)
        indirect case basicAuthApplication(Okta.BasicAuthApplication)
        indirect case bookmarkApplication(Okta.BookmarkApplication)
        indirect case browserPluginApplication(Okta.BrowserPluginApplication)
        indirect case openIdConnectApplication(Okta.OpenIdConnectApplication)
        indirect case saml11Application(Okta.Saml11Application)
        indirect case samlApplication(Okta.SamlApplication)
        indirect case securePasswordStoreApplication(Okta.SecurePasswordStoreApplication)
        indirect case wsFederationApplication(Okta.WsFederationApplication)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Groups.Apps.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["signOnMode"] == .string("OPENID_CONNECT") && json["name"] == .string("oidc_client") {
                    return .openIdConnectApplication(try Okta.OpenIdConnectApplication.coder.parse(json: json))
                }
                if json.isObject && json["signOnMode"] == .string("BASIC_AUTH") && json["name"] == .string("template_basic_auth") {
                    return .basicAuthApplication(try Okta.BasicAuthApplication.coder.parse(json: json))
                }
                if json.isObject && json["signOnMode"] == .string("BOOKMARK") && json["name"] == .string("bookmark") {
                    return .bookmarkApplication(try Okta.BookmarkApplication.coder.parse(json: json))
                }
                if json.isObject && json["signOnMode"] == .string("SECURE_PASSWORD_STORE") && json["name"] == .string("template_sps") {
                    return .securePasswordStoreApplication(try Okta.SecurePasswordStoreApplication.coder.parse(json: json))
                }
                if json.isObject && json["signOnMode"] == .string("WS_FEDERATION") && json["name"] == .string("template_wsfed") {
                    return .wsFederationApplication(try Okta.WsFederationApplication.coder.parse(json: json))
                }
                if json.isObject && json["signOnMode"] == .string("BROWSER_PLUGIN") { return .browserPluginApplication(try Okta.BrowserPluginApplication.coder.parse(json: json)) }
                if json.isObject && json["signOnMode"] == .string("SAML_1_1") { return .saml11Application(try Okta.Saml11Application.coder.parse(json: json)) }
                if json.isObject && json["signOnMode"] == .string("AUTO_LOGIN") { return .autoLoginApplication(try Okta.AutoLoginApplication.coder.parse(json: json)) }
                if json.isObject && json["signOnMode"] == .string("SAML_2_0") { return .samlApplication(try Okta.SamlApplication.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoLoginApplication(let value): try Okta.AutoLoginApplication.coder.json(value)
                case .basicAuthApplication(let value): try Okta.BasicAuthApplication.coder.json(value)
                case .bookmarkApplication(let value): try Okta.BookmarkApplication.coder.json(value)
                case .browserPluginApplication(let value): try Okta.BrowserPluginApplication.coder.json(value)
                case .openIdConnectApplication(let value): try Okta.OpenIdConnectApplication.coder.json(value)
                case .saml11Application(let value): try Okta.Saml11Application.coder.json(value)
                case .samlApplication(let value): try Okta.SamlApplication.coder.json(value)
                case .securePasswordStoreApplication(let value): try Okta.SecurePasswordStoreApplication.coder.json(value)
                case .wsFederationApplication(let value): try Okta.WsFederationApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
