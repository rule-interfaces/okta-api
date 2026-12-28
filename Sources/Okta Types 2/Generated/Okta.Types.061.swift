import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignInPage: Hashable, Sendable, JSON.Coded {
        @Named("pageContent")
        public var pageContent: String?
        @Named("contentSecurityPolicySetting")
        public var contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting?
        @Named("widgetConfiguration")
        public var widgetConfiguration: Okta.WidgetConfiguration?
        @Named("widgetCustomizations")
        public var widgetCustomizations: Okta.SignInPage.WidgetCustomizations?
        @Named("widgetVersion")
        public var widgetVersion: String?

        @inline(never)
        public init(
            pageContent: String? = nil,
            contentSecurityPolicySetting: Okta.ContentSecurityPolicySetting? = nil,
            widgetConfiguration: Okta.WidgetConfiguration? = nil,
            widgetCustomizations: Okta.SignInPage.WidgetCustomizations? = nil,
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

extension Okta.SignInPage.WidgetCustomizations.WidgetGeneration {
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

extension Okta.SignInPage.WidgetCustomizations {
    public enum WidgetGeneration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case g2
        case g3
        case other(String)
    }
}

extension Okta.SignInPage {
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
        public var widgetGeneration: Okta.SignInPage.WidgetCustomizations.WidgetGeneration?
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
            widgetGeneration: Okta.SignInPage.WidgetCustomizations.WidgetGeneration? = nil,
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
