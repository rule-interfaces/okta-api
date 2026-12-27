import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CAPTCHAInstance: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("secretKey")
        public var secretKey: String?
        @Named("siteKey")
        public var siteKey: String?
        public var type: Okta.CAPTCHAInstance.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(id: String? = nil, name: String? = nil, secretKey: String? = nil, siteKey: String? = nil, type: Okta.CAPTCHAInstance.TypeValue? = nil, links: Okta.LinksSelf? = nil) {
            self.id = id
            self.name = name
            self.secretKey = secretKey
            self.siteKey = siteKey
            self.type = type
            self.links = links
        }
    }
}

extension Okta.CAPTCHAInstance.TypeValue {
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

extension Okta.CAPTCHAInstance {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hcaptcha
        case recaptchaV2
        case other(String)
    }
}
