import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetConfiguration: Hashable, Sendable, JSON.Coded {
        public var assets: Okta.WidgetConfiguration.Assets?
        @Named("brandName")
        public var brandName: String?
        public var colors: Okta.WidgetConfiguration.Colors?
        public var features: Okta.WidgetConfiguration.Features?
        public var hcaptcha: Okta.WidgetConfiguration.Hcaptcha?
        @Named("helpLinks")
        public var helpLinks: Okta.WidgetConfiguration.HelpLinks?
        @Named("helpSupportNumber")
        public var helpSupportNumber: String?
        public var i18n: [String: [String: String]]?
        public var language: String?
        public var logo: String?
        @Named("logoText")
        public var logoText: String?
        public var recaptcha: Okta.WidgetConfiguration.Recaptcha?
        @Named("signOutLink")
        public var signOutLink: String?
        public var theme: Okta.WidgetConfiguration.Theme?

        public init(
            assets: Okta.WidgetConfiguration.Assets? = nil,
            brandName: String? = nil,
            colors: Okta.WidgetConfiguration.Colors? = nil,
            features: Okta.WidgetConfiguration.Features? = nil,
            hcaptcha: Okta.WidgetConfiguration.Hcaptcha? = nil,
            helpLinks: Okta.WidgetConfiguration.HelpLinks? = nil,
            helpSupportNumber: String? = nil,
            i18n: [String: [String: String]]? = nil,
            language: String? = nil,
            logo: String? = nil,
            logoText: String? = nil,
            recaptcha: Okta.WidgetConfiguration.Recaptcha? = nil,
            signOutLink: String? = nil,
            theme: Okta.WidgetConfiguration.Theme? = nil
        ) {
            self.assets = assets
            self.brandName = brandName
            self.colors = colors
            self.features = features
            self.hcaptcha = hcaptcha
            self.helpLinks = helpLinks
            self.helpSupportNumber = helpSupportNumber
            self.i18n = i18n
            self.language = language
            self.logo = logo
            self.logoText = logoText
            self.recaptcha = recaptcha
            self.signOutLink = signOutLink
            self.theme = theme
        }
    }
}

extension Okta.WidgetConfiguration.HelpLinks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FactorPage: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var href: String
        public var target: String?

        public init(text: String, href: String, target: String? = nil) {
            self.text = text
            self.href = href
            self.target = target
        }
    }
}

extension Okta.WidgetConfiguration.HelpLinks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var href: String
        public var target: String?

        public init(text: String, href: String, target: String? = nil) {
            self.text = text
            self.href = href
            self.target = target
        }
    }
}

extension Okta.WidgetConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        @Named("baseUrl")
        public var baseUrl: String?

        public init(baseUrl: String? = nil) {
            self.baseUrl = baseUrl
        }
    }
}

extension Okta.WidgetConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var brand: String?

        public init(brand: String? = nil) {
            self.brand = brand
        }
    }
}

extension Okta.WidgetConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        public var router: Bool?
        @Named("securityImage")
        public var securityImage: Bool?
        @Named("rememberMe")
        public var rememberMe: Bool?
        @Named("autoPush")
        public var autoPush: Bool?
        @Named("smsRecovery")
        public var smsRecovery: Bool?
        @Named("callRecovery")
        public var callRecovery: Bool?
        @Named("emailRecovery")
        public var emailRecovery: Bool?
        public var webauthn: Bool?
        @Named("selfServiceUnlock")
        public var selfServiceUnlock: Bool?
        @Named("multiOptionalFactorEnroll")
        public var multiOptionalFactorEnroll: Bool?
        @Named("deviceFingerprinting")
        public var deviceFingerprinting: Bool?
        @Named("hideSignOutLinkInMFA")
        public var hideSignOutLinkInMfa: Bool?
        @Named("hideBackToSignInForReset")
        public var hideBackToSignInForReset: Bool?
        @Named("customExpiredPassword")
        public var customExpiredPassword: Bool?
        public var registration: Bool?
        @Named("idpDiscovery")
        public var idpDiscovery: Bool?
        @Named("passwordlessAuth")
        public var passwordlessAuth: Bool?
        @Named("showPasswordToggleOnSignInPage")
        public var showPasswordToggleOnSignInPage: Bool?
        @Named("trackTypingPattern")
        public var trackTypingPattern: Bool?
        @Named("redirectByFormSubmit")
        public var redirectByFormSubmit: Bool?
        @Named("sameDeviceOVEnrollmentEnabled")
        public var sameDeviceOvEnrollmentEnabled: Bool?
        @Named("useDeviceFingerprintForSecurityImage")
        public var useDeviceFingerprintForSecurityImage: Bool?
        @Named("showPasswordRequirementsAsHtmlList")
        public var showPasswordRequirementsAsHtmlList: Bool?
        @Named("mfaOnlyFlow")
        public var mfaOnlyFlow: Bool?

        public init(
            router: Bool? = nil,
            securityImage: Bool? = nil,
            rememberMe: Bool? = nil,
            autoPush: Bool? = nil,
            smsRecovery: Bool? = nil,
            callRecovery: Bool? = nil,
            emailRecovery: Bool? = nil,
            webauthn: Bool? = nil,
            selfServiceUnlock: Bool? = nil,
            multiOptionalFactorEnroll: Bool? = nil,
            deviceFingerprinting: Bool? = nil,
            hideSignOutLinkInMfa: Bool? = nil,
            hideBackToSignInForReset: Bool? = nil,
            customExpiredPassword: Bool? = nil,
            registration: Bool? = nil,
            idpDiscovery: Bool? = nil,
            passwordlessAuth: Bool? = nil,
            showPasswordToggleOnSignInPage: Bool? = nil,
            trackTypingPattern: Bool? = nil,
            redirectByFormSubmit: Bool? = nil,
            sameDeviceOvEnrollmentEnabled: Bool? = nil,
            useDeviceFingerprintForSecurityImage: Bool? = nil,
            showPasswordRequirementsAsHtmlList: Bool? = nil,
            mfaOnlyFlow: Bool? = nil
        ) {
            self.router = router
            self.securityImage = securityImage
            self.rememberMe = rememberMe
            self.autoPush = autoPush
            self.smsRecovery = smsRecovery
            self.callRecovery = callRecovery
            self.emailRecovery = emailRecovery
            self.webauthn = webauthn
            self.selfServiceUnlock = selfServiceUnlock
            self.multiOptionalFactorEnroll = multiOptionalFactorEnroll
            self.deviceFingerprinting = deviceFingerprinting
            self.hideSignOutLinkInMfa = hideSignOutLinkInMfa
            self.hideBackToSignInForReset = hideBackToSignInForReset
            self.customExpiredPassword = customExpiredPassword
            self.registration = registration
            self.idpDiscovery = idpDiscovery
            self.passwordlessAuth = passwordlessAuth
            self.showPasswordToggleOnSignInPage = showPasswordToggleOnSignInPage
            self.trackTypingPattern = trackTypingPattern
            self.redirectByFormSubmit = redirectByFormSubmit
            self.sameDeviceOvEnrollmentEnabled = sameDeviceOvEnrollmentEnabled
            self.useDeviceFingerprintForSecurityImage = useDeviceFingerprintForSecurityImage
            self.showPasswordRequirementsAsHtmlList = showPasswordRequirementsAsHtmlList
            self.mfaOnlyFlow = mfaOnlyFlow
        }
    }
}

extension Okta.WidgetConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hcaptcha: Hashable, Sendable, JSON.Coded {
        @Named("scriptSource")
        public var scriptSource: String?
        @Named("scriptParams")
        public var scriptParams: [String: String]?

        public init(scriptSource: String? = nil, scriptParams: [String: String]? = nil) {
            self.scriptSource = scriptSource
            self.scriptParams = scriptParams
        }
    }
}

extension Okta.WidgetConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HelpLinks: Hashable, Sendable, JSON.Coded {
        public var help: String?
        @Named("forgotPassword")
        public var forgotPassword: String?
        @Named("factorPage")
        public var factorPage: Okta.WidgetConfiguration.HelpLinks.FactorPage?
        public var unlock: String?
        public var custom: [Okta.WidgetConfiguration.HelpLinks.Custom]?

        public init(
            help: String? = nil,
            forgotPassword: String? = nil,
            factorPage: Okta.WidgetConfiguration.HelpLinks.FactorPage? = nil,
            unlock: String? = nil,
            custom: [Okta.WidgetConfiguration.HelpLinks.Custom]? = nil
        ) {
            self.help = help
            self.forgotPassword = forgotPassword
            self.factorPage = factorPage
            self.unlock = unlock
            self.custom = custom
        }
    }
}

extension Okta.WidgetConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recaptcha: Hashable, Sendable, JSON.Coded {
        @Named("scriptSource")
        public var scriptSource: String?

        public init(scriptSource: String? = nil) {
            self.scriptSource = scriptSource
        }
    }
}

extension Okta.WidgetConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Theme: Hashable, Sendable, JSON.Coded {
        public var tokens: Okta.Indirect<Okta.WidgetConfigurationThemeTokens>?

        public init(tokens: Okta.Indirect<Okta.WidgetConfigurationThemeTokens>? = nil) {
            self.tokens = tokens
        }
    }
}
