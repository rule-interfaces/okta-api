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

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Captchas: Captchas.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [Okta.CAPTCHAInstance]
            func create(_ request: OktaContracts2.Api.V1.Captchas.Request.Create) async throws(Okta.Failure) -> Okta.CAPTCHAInstance
            func get(captchaId: String) async throws(Okta.Failure) -> Okta.CAPTCHAInstance
            func update(captchaId: String, _ request: OktaContracts2.Api.V1.Captchas.Request.Update) async throws(Okta.Failure) -> Okta.CAPTCHAInstance
            func replace(captchaId: String, _ request: OktaContracts2.Api.V1.Captchas.Request.Replace) async throws(Okta.Failure) -> Okta.CAPTCHAInstance
            func delete(captchaId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Captchas: HTTP.Interface {}

extension OktaContracts2.Api.V1.Captchas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/captchas"
    }
}

extension OktaContracts2.Api.V1.Captchas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/captchas"
        HTTP.Body.json(OktaContracts2.Api.V1.Captchas.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.Captchas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/captchas"
        \.captchaId
    }
}

extension OktaContracts2.Api.V1.Captchas.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/captchas"
        \.captchaId
        HTTP.Body.json(OktaContracts2.Api.V1.Captchas.Request.Update.self)
    }
}

extension OktaContracts2.Api.V1.Captchas.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/captchas"
        \.captchaId
        HTTP.Body.json(OktaContracts2.Api.V1.Captchas.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.Captchas.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/captchas"
        \.captchaId
    }
}

extension OktaContracts2.Api.V1.Captchas {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Captchas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("secretKey")
        public var secretKey: String?
        @Named("siteKey")
        public var siteKey: String?
        public var type: OktaContracts2.Api.V1.Captchas.Request.Create.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            id: String? = nil,
            name: String? = nil,
            secretKey: String? = nil,
            siteKey: String? = nil,
            type: OktaContracts2.Api.V1.Captchas.Request.Create.TypeValue? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.id = id
            self.name = name
            self.secretKey = secretKey
            self.siteKey = siteKey
            self.type = type
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.Captchas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("secretKey")
        public var secretKey: String?
        @Named("siteKey")
        public var siteKey: String?
        public var type: OktaContracts2.Api.V1.Captchas.Request.Update.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            id: String? = nil,
            name: String? = nil,
            secretKey: String? = nil,
            siteKey: String? = nil,
            type: OktaContracts2.Api.V1.Captchas.Request.Update.TypeValue? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.id = id
            self.name = name
            self.secretKey = secretKey
            self.siteKey = siteKey
            self.type = type
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.Captchas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("secretKey")
        public var secretKey: String?
        @Named("siteKey")
        public var siteKey: String?
        public var type: OktaContracts2.Api.V1.Captchas.Request.Replace.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            id: String? = nil,
            name: String? = nil,
            secretKey: String? = nil,
            siteKey: String? = nil,
            type: OktaContracts2.Api.V1.Captchas.Request.Replace.TypeValue? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.id = id
            self.name = name
            self.secretKey = secretKey
            self.siteKey = siteKey
            self.type = type
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.Captchas.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HCAPTCHA": .hcaptcha
            case "RECAPTCHA_V2": .recaptchaV2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hcaptcha: "HCAPTCHA"
        case .recaptchaV2: "RECAPTCHA_V2"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.Captchas.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hcaptcha
        case recaptchaV2
        case other(String)
    }
}

extension OktaContracts2.Api.V1.Captchas.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HCAPTCHA": .hcaptcha
            case "RECAPTCHA_V2": .recaptchaV2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hcaptcha: "HCAPTCHA"
        case .recaptchaV2: "RECAPTCHA_V2"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.Captchas.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hcaptcha
        case recaptchaV2
        case other(String)
    }
}

extension OktaContracts2.Api.V1.Captchas.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HCAPTCHA": .hcaptcha
            case "RECAPTCHA_V2": .recaptchaV2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hcaptcha: "HCAPTCHA"
        case .recaptchaV2: "RECAPTCHA_V2"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.Captchas.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hcaptcha
        case recaptchaV2
        case other(String)
    }
}
