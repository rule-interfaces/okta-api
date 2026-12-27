import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Captcha: Captcha.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.OrgCAPTCHASettings
            func replace(_ request: OktaContracts4.Api.V1.Org.Captcha.Request.Replace) async throws(Okta.Failure) -> Okta.OrgCAPTCHASettings
            func delete() async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Org.Captcha: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Captcha.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/captcha"
    }
}

extension OktaContracts4.Api.V1.Org.Captcha.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/org/captcha"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Captcha.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.Org.Captcha.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/org/captcha"
    }
}

extension OktaContracts4.Api.V1.Org.Captcha {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.Captcha.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("captchaId")
        public var captchaId: String?
        @Named("enabledPages")
        public var enabledPages: [OktaContracts4.Api.V1.Org.Captcha.Request.Replace.EnabledPages]?
        @Named("_links")
        public var links: OktaContracts4.Api.V1.Org.Captcha.Request.Replace.Links?

        public init(
            captchaId: String? = nil,
            enabledPages: [OktaContracts4.Api.V1.Org.Captcha.Request.Replace.EnabledPages]? = nil,
            links: OktaContracts4.Api.V1.Org.Captcha.Request.Replace.Links? = nil
        ) {
            self.captchaId = captchaId
            self.enabledPages = enabledPages
            self.links = links
        }
    }
}

extension OktaContracts4.Api.V1.Org.Captcha.Request.Replace.EnabledPages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIGN_IN": .signIn
            case "SSPR": .sspr
            case "SSR": .ssr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signIn: "SIGN_IN"
        case .sspr: "SSPR"
        case .ssr: "SSR"
        case .other(let value): value
        }
    }
}

extension OktaContracts4.Api.V1.Org.Captcha.Request.Replace {
    public enum EnabledPages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signIn
        case sspr
        case ssr
        case other(String)
    }
}

extension OktaContracts4.Api.V1.Org.Captcha.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil) {
            self.`self` = _self
        }
    }
}
