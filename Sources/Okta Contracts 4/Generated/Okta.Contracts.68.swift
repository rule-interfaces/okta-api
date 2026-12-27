public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts4.Api.V1.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            func list(policyId: String) async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Policies.App.Reply.List]
        }
    }
}

extension OktaContracts4.Api.V1.Policies.App: HTTP.Interface {}

extension OktaContracts4.Api.V1.Policies.App.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/policies"
        \.policyId
        "app"
    }
}

extension OktaContracts4.Api.V1.Policies.App {
    public enum Reply {}
}

extension OktaContracts4.Api.V1.Policies.App.Reply {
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

extension OktaContracts4.Api.V1.Policies.App.Reply.List {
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
