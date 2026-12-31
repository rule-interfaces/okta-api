import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwaApplicationSettingsApplication: Hashable, Sendable, JSON.Coded {
        @Named("buttonField")
        public var buttonField: String
        @Named("passwordField")
        public var passwordField: String
        public var url: String
        @Named("usernameField")
        public var usernameField: String
        @Named("buttonSelector")
        public var buttonSelector: String?
        @Named("extraFieldSelector")
        public var extraFieldSelector: String?
        @Named("extraFieldValue")
        public var extraFieldValue: String?
        @Named("loginUrlRegex")
        public var loginUrlRegex: String?
        @Named("passwordSelector")
        public var passwordSelector: String?
        @Named("targetURL")
        public var targetUrl: String?
        @Named("userNameSelector")
        public var userNameSelector: String?

        public init(
            buttonField: String,
            passwordField: String,
            url: String,
            usernameField: String,
            buttonSelector: String? = nil,
            extraFieldSelector: String? = nil,
            extraFieldValue: String? = nil,
            loginUrlRegex: String? = nil,
            passwordSelector: String? = nil,
            targetUrl: String? = nil,
            userNameSelector: String? = nil
        ) {
            self.buttonField = buttonField
            self.passwordField = passwordField
            self.url = url
            self.usernameField = usernameField
            self.buttonSelector = buttonSelector
            self.extraFieldSelector = extraFieldSelector
            self.extraFieldValue = extraFieldValue
            self.loginUrlRegex = loginUrlRegex
            self.passwordSelector = passwordSelector
            self.targetUrl = targetUrl
            self.userNameSelector = userNameSelector
        }
    }
}
