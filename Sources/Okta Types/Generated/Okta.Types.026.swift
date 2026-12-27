import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeResponse: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImage")
        public var backgroundImage: String?
        @Named("emailTemplateTouchPointVariant")
        public var emailTemplateTouchPointVariant: Okta.ThemeResponse.EmailTemplateTouchPointVariant?
        @Named("endUserDashboardTouchPointVariant")
        public var endUserDashboardTouchPointVariant: Okta.ThemeResponse.EndUserDashboardTouchPointVariant?
        @Named("errorPageTouchPointVariant")
        public var errorPageTouchPointVariant: Okta.ThemeResponse.ErrorPageTouchPointVariant?
        public var favicon: String?
        public var id: String?
        @Named("loadingPageTouchPointVariant")
        public var loadingPageTouchPointVariant: Okta.ThemeResponse.LoadingPageTouchPointVariant?
        public var logo: String?
        @Named("primaryColorContrastHex")
        public var primaryColorContrastHex: String?
        @Named("primaryColorHex")
        public var primaryColorHex: String?
        @Named("secondaryColorContrastHex")
        public var secondaryColorContrastHex: String?
        @Named("secondaryColorHex")
        public var secondaryColorHex: String?
        @Named("signInPageTouchPointVariant")
        public var signInPageTouchPointVariant: Okta.ThemeResponse.SignInPageTouchPointVariant?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            backgroundImage: String? = nil,
            emailTemplateTouchPointVariant: Okta.ThemeResponse.EmailTemplateTouchPointVariant? = nil,
            endUserDashboardTouchPointVariant: Okta.ThemeResponse.EndUserDashboardTouchPointVariant? = nil,
            errorPageTouchPointVariant: Okta.ThemeResponse.ErrorPageTouchPointVariant? = nil,
            favicon: String? = nil,
            id: String? = nil,
            loadingPageTouchPointVariant: Okta.ThemeResponse.LoadingPageTouchPointVariant? = nil,
            logo: String? = nil,
            primaryColorContrastHex: String? = nil,
            primaryColorHex: String? = nil,
            secondaryColorContrastHex: String? = nil,
            secondaryColorHex: String? = nil,
            signInPageTouchPointVariant: Okta.ThemeResponse.SignInPageTouchPointVariant? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.backgroundImage = backgroundImage
            self.emailTemplateTouchPointVariant = emailTemplateTouchPointVariant
            self.endUserDashboardTouchPointVariant = endUserDashboardTouchPointVariant
            self.errorPageTouchPointVariant = errorPageTouchPointVariant
            self.favicon = favicon
            self.id = id
            self.loadingPageTouchPointVariant = loadingPageTouchPointVariant
            self.logo = logo
            self.primaryColorContrastHex = primaryColorContrastHex
            self.primaryColorHex = primaryColorHex
            self.secondaryColorContrastHex = secondaryColorContrastHex
            self.secondaryColorHex = secondaryColorHex
            self.signInPageTouchPointVariant = signInPageTouchPointVariant
            self.links = links
        }
    }
}

extension Okta.ThemeResponse.EmailTemplateTouchPointVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_THEME": .fullTheme
            case "OKTA_DEFAULT": .oktaDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullTheme: "FULL_THEME"
        case .oktaDefault: "OKTA_DEFAULT"
        case .other(let value): value
        }
    }
}

extension Okta.ThemeResponse.EndUserDashboardTouchPointVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_THEME": .fullTheme
            case "LOGO_ON_FULL_WHITE_BACKGROUND": .logoOnFullWhiteBackground
            case "OKTA_DEFAULT": .oktaDefault
            case "WHITE_LOGO_BACKGROUND": .whiteLogoBackground
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullTheme: "FULL_THEME"
        case .logoOnFullWhiteBackground: "LOGO_ON_FULL_WHITE_BACKGROUND"
        case .oktaDefault: "OKTA_DEFAULT"
        case .whiteLogoBackground: "WHITE_LOGO_BACKGROUND"
        case .other(let value): value
        }
    }
}

extension Okta.ThemeResponse.ErrorPageTouchPointVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BACKGROUND_IMAGE": .backgroundImage
            case "BACKGROUND_SECONDARY_COLOR": .backgroundSecondaryColor
            case "OKTA_DEFAULT": .oktaDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .backgroundImage: "BACKGROUND_IMAGE"
        case .backgroundSecondaryColor: "BACKGROUND_SECONDARY_COLOR"
        case .oktaDefault: "OKTA_DEFAULT"
        case .other(let value): value
        }
    }
}

extension Okta.ThemeResponse.LoadingPageTouchPointVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "OKTA_DEFAULT": .oktaDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .oktaDefault: "OKTA_DEFAULT"
        case .other(let value): value
        }
    }
}

extension Okta.ThemeResponse.SignInPageTouchPointVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BACKGROUND_IMAGE": .backgroundImage
            case "BACKGROUND_SECONDARY_COLOR": .backgroundSecondaryColor
            case "OKTA_DEFAULT": .oktaDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .backgroundImage: "BACKGROUND_IMAGE"
        case .backgroundSecondaryColor: "BACKGROUND_SECONDARY_COLOR"
        case .oktaDefault: "OKTA_DEFAULT"
        case .other(let value): value
        }
    }
}

extension Okta.ThemeResponse {
    public enum EmailTemplateTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTheme
        case oktaDefault
        case other(String)
    }
}

extension Okta.ThemeResponse {
    public enum EndUserDashboardTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTheme
        case logoOnFullWhiteBackground
        case oktaDefault
        case whiteLogoBackground
        case other(String)
    }
}

extension Okta.ThemeResponse {
    public enum ErrorPageTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backgroundImage
        case backgroundSecondaryColor
        case oktaDefault
        case other(String)
    }
}

extension Okta.ThemeResponse {
    public enum LoadingPageTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case oktaDefault
        case other(String)
    }
}

extension Okta.ThemeResponse {
    public enum SignInPageTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backgroundImage
        case backgroundSecondaryColor
        case oktaDefault
        case other(String)
    }
}
