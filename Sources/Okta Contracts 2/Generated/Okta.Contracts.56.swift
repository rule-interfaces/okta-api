import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Themes: Themes.Interface, Sendable {
        public protocol Interface {
            var backgroundImage: OktaContracts2.Api.V1.Brands.Themes.BackgroundImage { get }
            var favicon: OktaContracts2.Api.V1.Brands.Themes.Favicon { get }
            var logo: OktaContracts2.Api.V1.Brands.Themes.Logo { get }
            func list(brandId: String) async throws(Okta.Failure) -> [Okta.ThemeResponse]
            func get(brandId: String, themeId: String) async throws(Okta.Failure) -> Okta.ThemeResponse
            func replace(brandId: String, themeId: String, _ request: OktaContracts2.Api.V1.Brands.Themes.Request.Replace) async throws(Okta.Failure) -> Okta.ThemeResponse
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Themes: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Themes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "themes"
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "themes"
        \.themeId
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        "themes"
        \.themeId
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Themes.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Themes {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Themes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("emailTemplateTouchPointVariant")
        public var emailTemplateTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EmailTemplateTouchPointVariant
        @Named("endUserDashboardTouchPointVariant")
        public var endUserDashboardTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EndUserDashboardTouchPointVariant
        @Named("errorPageTouchPointVariant")
        public var errorPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.ErrorPageTouchPointVariant
        @Named("primaryColorHex")
        public var primaryColorHex: String
        @Named("secondaryColorHex")
        public var secondaryColorHex: String
        @Named("signInPageTouchPointVariant")
        public var signInPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.SignInPageTouchPointVariant
        @Named("loadingPageTouchPointVariant")
        public var loadingPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.LoadingPageTouchPointVariant?
        @Named("primaryColorContrastHex")
        public var primaryColorContrastHex: String?
        @Named("secondaryColorContrastHex")
        public var secondaryColorContrastHex: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            emailTemplateTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EmailTemplateTouchPointVariant,
            endUserDashboardTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EndUserDashboardTouchPointVariant,
            errorPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.ErrorPageTouchPointVariant,
            primaryColorHex: String,
            secondaryColorHex: String,
            signInPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.SignInPageTouchPointVariant,
            loadingPageTouchPointVariant: OktaContracts2.Api.V1.Brands.Themes.Request.Replace.LoadingPageTouchPointVariant? = nil,
            primaryColorContrastHex: String? = nil,
            secondaryColorContrastHex: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.emailTemplateTouchPointVariant = emailTemplateTouchPointVariant
            self.endUserDashboardTouchPointVariant = endUserDashboardTouchPointVariant
            self.errorPageTouchPointVariant = errorPageTouchPointVariant
            self.primaryColorHex = primaryColorHex
            self.secondaryColorHex = secondaryColorHex
            self.signInPageTouchPointVariant = signInPageTouchPointVariant
            self.loadingPageTouchPointVariant = loadingPageTouchPointVariant
            self.primaryColorContrastHex = primaryColorContrastHex
            self.secondaryColorContrastHex = secondaryColorContrastHex
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EmailTemplateTouchPointVariant {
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

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace.EndUserDashboardTouchPointVariant {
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

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace.ErrorPageTouchPointVariant {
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

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace.LoadingPageTouchPointVariant {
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

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace.SignInPageTouchPointVariant {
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

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace {
    public enum EmailTemplateTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTheme
        case oktaDefault
        case other(String)
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace {
    public enum EndUserDashboardTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTheme
        case logoOnFullWhiteBackground
        case oktaDefault
        case whiteLogoBackground
        case other(String)
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace {
    public enum ErrorPageTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backgroundImage
        case backgroundSecondaryColor
        case oktaDefault
        case other(String)
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace {
    public enum LoadingPageTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case oktaDefault
        case other(String)
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Request.Replace {
    public enum SignInPageTouchPointVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backgroundImage
        case backgroundSecondaryColor
        case oktaDefault
        case other(String)
    }
}
