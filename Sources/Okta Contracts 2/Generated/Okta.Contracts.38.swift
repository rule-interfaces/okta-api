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
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands.Pages.SignIn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customized: Customized.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.GetHeaders, Okta.SignInPage>
            func replace(
                brandId: String,
                _ request: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.ReplaceHeaders, Okta.SignInPage>
            func delete(brandId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "pages/sign-in/customized"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.GetHeaders>, HTTP.Reply.JSON<Okta.SignInPage.Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.GetHeaders.self), HTTP.Reply.JSON(Okta.SignInPage.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        "pages/sign-in/customized"
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.ReplaceHeaders>, HTTP.Reply.JSON<Okta.SignInPage.Codec>>,
            Okta.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Okta.SignInPage.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/brands"
        \.brandId
        "pages/sign-in/customized"
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("pageContent")
        public var pageContent: String?
        @Named("contentSecurityPolicySetting")
        public var contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting?
        @Named("widgetConfiguration")
        public var widgetConfiguration: Okta.WidgetConfiguration?
        @Named("widgetCustomizations")
        public var widgetCustomizations: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations?
        @Named("widgetVersion")
        public var widgetVersion: String?

        @inline(never)
        public init(
            pageContent: String? = nil,
            contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil,
            widgetConfiguration: Okta.WidgetConfiguration? = nil,
            widgetCustomizations: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations? = nil,
            widgetVersion: String? = nil
        ) {
            self.pageContent = pageContent
            self.contentSecurityPolicySetting = contentSecurityPolicySetting
            self.widgetConfiguration = widgetConfiguration
            self.widgetCustomizations = widgetCustomizations
            self.widgetVersion = widgetVersion
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized {
    public enum Reply {}
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations.WidgetGeneration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "G2": .g2
            case "G3": .g3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .g2: "G2"
        case .g3: "G3"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations {
    public enum WidgetGeneration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case g2
        case g3
        case other(String)
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetCustomizations: Hashable, Sendable, JSON.Coded {
        @Named("signInLabel")
        public var signInLabel: String?
        @Named("usernameLabel")
        public var usernameLabel: String?
        @Named("usernameInfoTip")
        public var usernameInfoTip: String?
        @Named("passwordLabel")
        public var passwordLabel: String?
        @Named("passwordInfoTip")
        public var passwordInfoTip: String?
        @Named("showPasswordVisibilityToggle")
        public var showPasswordVisibilityToggle: Bool?
        @Named("showUserIdentifier")
        public var showUserIdentifier: Bool?
        @Named("forgotPasswordLabel")
        public var forgotPasswordLabel: String?
        @Named("forgotPasswordUrl")
        public var forgotPasswordUrl: String?
        @Named("unlockAccountLabel")
        public var unlockAccountLabel: String?
        @Named("unlockAccountUrl")
        public var unlockAccountUrl: String?
        @Named("helpLabel")
        public var helpLabel: String?
        @Named("helpUrl")
        public var helpUrl: String?
        @Named("customLink1Label")
        public var customLink1Label: String?
        @Named("customLink1Url")
        public var customLink1Url: String?
        @Named("customLink2Label")
        public var customLink2Label: String?
        @Named("customLink2Url")
        public var customLink2Url: String?
        @Named("authenticatorPageCustomLinkLabel")
        public var authenticatorPageCustomLinkLabel: String?
        @Named("authenticatorPageCustomLinkUrl")
        public var authenticatorPageCustomLinkUrl: String?
        @Named("classicRecoveryFlowEmailOrUsernameLabel")
        public var classicRecoveryFlowEmailOrUsernameLabel: String?
        @Named("widgetGeneration")
        public var widgetGeneration: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations.WidgetGeneration?
        @Named("postAuthKeepMeSignedInPrompt")
        public var postAuthKeepMeSignedInPrompt: Okta.PostAuthKeepMeSignedInPrompt?
        @Named("classicFooterHelpTitle")
        public var classicFooterHelpTitle: String?
        @Named("gracePeriodRequiredSoon")
        public var gracePeriodRequiredSoon: Okta.GracePeriodRequiredSoon?

        public init(
            signInLabel: String? = nil,
            usernameLabel: String? = nil,
            usernameInfoTip: String? = nil,
            passwordLabel: String? = nil,
            passwordInfoTip: String? = nil,
            showPasswordVisibilityToggle: Bool? = nil,
            showUserIdentifier: Bool? = nil,
            forgotPasswordLabel: String? = nil,
            forgotPasswordUrl: String? = nil,
            unlockAccountLabel: String? = nil,
            unlockAccountUrl: String? = nil,
            helpLabel: String? = nil,
            helpUrl: String? = nil,
            customLink1Label: String? = nil,
            customLink1Url: String? = nil,
            customLink2Label: String? = nil,
            customLink2Url: String? = nil,
            authenticatorPageCustomLinkLabel: String? = nil,
            authenticatorPageCustomLinkUrl: String? = nil,
            classicRecoveryFlowEmailOrUsernameLabel: String? = nil,
            widgetGeneration: OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Request.Replace.WidgetCustomizations.WidgetGeneration? = nil,
            postAuthKeepMeSignedInPrompt: Okta.PostAuthKeepMeSignedInPrompt? = nil,
            classicFooterHelpTitle: String? = nil,
            gracePeriodRequiredSoon: Okta.GracePeriodRequiredSoon? = nil
        ) {
            self.signInLabel = signInLabel
            self.usernameLabel = usernameLabel
            self.usernameInfoTip = usernameInfoTip
            self.passwordLabel = passwordLabel
            self.passwordInfoTip = passwordInfoTip
            self.showPasswordVisibilityToggle = showPasswordVisibilityToggle
            self.showUserIdentifier = showUserIdentifier
            self.forgotPasswordLabel = forgotPasswordLabel
            self.forgotPasswordUrl = forgotPasswordUrl
            self.unlockAccountLabel = unlockAccountLabel
            self.unlockAccountUrl = unlockAccountUrl
            self.helpLabel = helpLabel
            self.helpUrl = helpUrl
            self.customLink1Label = customLink1Label
            self.customLink1Url = customLink1Url
            self.customLink2Label = customLink2Label
            self.customLink2Url = customLink2Url
            self.authenticatorPageCustomLinkLabel = authenticatorPageCustomLinkLabel
            self.authenticatorPageCustomLinkUrl = authenticatorPageCustomLinkUrl
            self.classicRecoveryFlowEmailOrUsernameLabel = classicRecoveryFlowEmailOrUsernameLabel
            self.widgetGeneration = widgetGeneration
            self.postAuthKeepMeSignedInPrompt = postAuthKeepMeSignedInPrompt
            self.classicFooterHelpTitle = classicFooterHelpTitle
            self.gracePeriodRequiredSoon = gracePeriodRequiredSoon
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.ReplaceHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
