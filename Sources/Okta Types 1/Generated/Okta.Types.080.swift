import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerClientRateLimitSettings: Hashable, Sendable, JSON.Coded {
        @Named("defaultMode")
        public var defaultMode: Okta.PerClientRateLimitSettings.DefaultMode
        @Named("useCaseModeOverrides")
        public var useCaseModeOverrides: Okta.PerClientRateLimitSettings.UseCaseModeOverrides?

        public init(defaultMode: Okta.PerClientRateLimitSettings.DefaultMode, useCaseModeOverrides: Okta.PerClientRateLimitSettings.UseCaseModeOverrides? = nil) {
            self.defaultMode = defaultMode
            self.useCaseModeOverrides = useCaseModeOverrides
        }
    }
}

extension Okta.PerClientRateLimitSettings.DefaultMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension Okta.PerClientRateLimitSettings.UseCaseModeOverrides.LOGINPAGE {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension Okta.PerClientRateLimitSettings.UseCaseModeOverrides.OAUTH2AUTHORIZE {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension Okta.PerClientRateLimitSettings.UseCaseModeOverrides.OIEAPPINTENT {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "ENFORCE": .enforce
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .enforce: "ENFORCE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension Okta.PerClientRateLimitSettings.UseCaseModeOverrides {
    public enum LOGINPAGE: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension Okta.PerClientRateLimitSettings.UseCaseModeOverrides {
    public enum OAUTH2AUTHORIZE: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension Okta.PerClientRateLimitSettings.UseCaseModeOverrides {
    public enum OIEAPPINTENT: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension Okta.PerClientRateLimitSettings {
    public enum DefaultMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case enforce
        case preview
        case other(String)
    }
}

extension Okta.PerClientRateLimitSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UseCaseModeOverrides: Hashable, Sendable, JSON.Coded {
        @Named("LOGIN_PAGE")
        public var loginPage: Okta.PerClientRateLimitSettings.UseCaseModeOverrides.LOGINPAGE?
        @Named("OAUTH2_AUTHORIZE")
        public var oauth2Authorize: Okta.PerClientRateLimitSettings.UseCaseModeOverrides.OAUTH2AUTHORIZE?
        @Named("OIE_APP_INTENT")
        public var oieAppIntent: Okta.PerClientRateLimitSettings.UseCaseModeOverrides.OIEAPPINTENT?

        public init(
            loginPage: Okta.PerClientRateLimitSettings.UseCaseModeOverrides.LOGINPAGE? = nil,
            oauth2Authorize: Okta.PerClientRateLimitSettings.UseCaseModeOverrides.OAUTH2AUTHORIZE? = nil,
            oieAppIntent: Okta.PerClientRateLimitSettings.UseCaseModeOverrides.OIEAPPINTENT? = nil
        ) {
            self.loginPage = loginPage
            self.oauth2Authorize = oauth2Authorize
            self.oieAppIntent = oieAppIntent
        }
    }
}
