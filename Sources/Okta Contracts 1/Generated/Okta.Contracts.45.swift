import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts1.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var connections: OktaContracts1.Api.V1.Apps.Connections { get }
            var credentials: OktaContracts1.Api.V1.Apps.Credentials { get }
            var features: OktaContracts1.Api.V1.Apps.Features { get }
            var federatedClaims: OktaContracts1.Api.V1.Apps.FederatedClaims { get }
            var grants: OktaContracts1.Api.V1.Apps.Grants { get }
            var groupPush: OktaContracts1.Api.V1.Apps.GroupPush { get }
            var groups: OktaContracts1.Api.V1.Apps.Groups { get }
            var interclientAllowedApps: OktaContracts1.Api.V1.Apps.InterclientAllowedApps { get }
            var interclientTargetApps: OktaContracts1.Api.V1.Apps.InterclientTargetApps { get }
            var lifecycle: OktaContracts1.Api.V1.Apps.Lifecycle { get }
            var policies: OktaContracts1.Api.V1.Apps.Policies { get }
            var sso: OktaContracts1.Api.V1.Apps.Sso { get }
            var tokens: OktaContracts1.Api.V1.Apps.Tokens { get }
            var users: OktaContracts1.Api.V1.Apps.Users { get }
            var oauth2: OktaContracts1.Api.V1.Apps.Oauth2 { get }
            func list(_ query: OktaContracts1.Api.V1.Apps.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Apps.Reply.List]
            func create(
                _ query: OktaContracts1.Api.V1.Apps.Request.CreateQuery,
                _ headers: OktaContracts1.Api.V1.Apps.Request.CreateHeaders,
                _ request: OktaContracts1.Api.V1.Apps.Request.CreateBody
            ) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Reply.Create
            func get(appId: String, _ query: OktaContracts1.Api.V1.Apps.Request.GetQuery) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Reply.Get
            func replace(appId: String, _ request: OktaContracts1.Api.V1.Apps.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Reply.Replace
            func delete(appId: String) async throws(Okta.Failure)
            func logo(appId: String, _ request: OktaContracts1.Api.V1.Apps.Request.Logo) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Request.CreateQuery.self)
        HTTP.Header.record(OktaContracts1.Api.V1.Apps.Request.CreateHeaders.self)
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Request.CreateBody.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Request.GetQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/apps"
        \.appId
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Request.ReplaceBody.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
    }
}

extension OktaContracts1.Api.V1.Apps.Logo: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "logo"
        HTTP.Body.multipart(OktaContracts1.Api.V1.Apps.Request.Logo.self)
    }
}

extension OktaContracts1.Api.V1.Apps {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var after: String?
        @Named("useOptimization")
        public var useOptimization: Bool?
        @Named("alwaysIncludeVpnSettings")
        public var alwaysIncludeVpnSettings: Bool?
        public var limit: Int32?
        public var filter: String?
        public var expand: String?
        @Named("includeNonDeleted")
        public var includeNonDeleted: Bool?

        public init(
            q: String? = nil,
            after: String? = nil,
            useOptimization: Bool? = nil,
            alwaysIncludeVpnSettings: Bool? = nil,
            limit: Int32? = nil,
            filter: String? = nil,
            expand: String? = nil,
            includeNonDeleted: Bool? = nil
        ) {
            self.q = q
            self.after = after
            self.useOptimization = useOptimization
            self.alwaysIncludeVpnSettings = alwaysIncludeVpnSettings
            self.limit = limit
            self.filter = filter
            self.expand = expand
            self.includeNonDeleted = includeNonDeleted
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var activate: Bool?

        public init(activate: Bool? = nil) {
            self.activate = activate
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var oktaAccessGatewayAgent: String?

        public init(oktaAccessGatewayAgent: String? = nil) {
            self.oktaAccessGatewayAgent = oktaAccessGatewayAgent
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Apps.Request {
    public struct Logo: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension OktaContracts1.Api.V1.Apps {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Apps.Reply {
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

extension OktaContracts1.Api.V1.Apps.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Apps.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Apps.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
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

extension OktaContracts1.Api.V1.Apps.Reply.List {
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

extension OktaContracts1.Api.V1.Apps.Request.CreateHeaders {
    public static var names: [String] { ["OktaAccessGateway-Agent"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(oktaAccessGatewayAgent: values.oktaAccessGatewayAgent)
    }

    public var values: Values { .init(oktaAccessGatewayAgent: oktaAccessGatewayAgent) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts1.Api.V1.Apps.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("OktaAccessGateway-Agent")
        public var oktaAccessGatewayAgent: String?

        public init(oktaAccessGatewayAgent: String? = nil) {
            self.oktaAccessGatewayAgent = oktaAccessGatewayAgent
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Request.CreateBody {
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

extension OktaContracts1.Api.V1.Apps.Reply.Create {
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

extension OktaContracts1.Api.V1.Apps.Reply.Get {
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

extension OktaContracts1.Api.V1.Apps.Request.ReplaceBody {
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

extension OktaContracts1.Api.V1.Apps.Reply.Replace {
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

extension OktaContracts1.Api.V1.Apps.Request.Logo {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension OktaContracts1.Api.V1.Apps.Request.Logo {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
