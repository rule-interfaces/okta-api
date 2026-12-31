import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProviderProperties: Hashable, Sendable, JSON.Coded {
        @Named("inquiryTemplateId")
        public var inquiryTemplateId: String
        @Named("aalValue")
        public var aalValue: String?
        @Named("additionalAmr")
        public var additionalAmr: [Okta.IdentityProviderProperties.AdditionalAmr]?
        @Named("allowDynamicUserMatching")
        public var allowDynamicUserMatching: Bool?
        @Named("allowUserUpdates")
        public var allowUserUpdates: Bool?
        @Named("ialValue")
        public var ialValue: String?
        @Named("idvMetadata")
        public var idvMetadata: Okta.IdentityProviderProperties.IdvMetadata?

        public init(
            inquiryTemplateId: String,
            aalValue: String? = nil,
            additionalAmr: [Okta.IdentityProviderProperties.AdditionalAmr]? = nil,
            allowDynamicUserMatching: Bool? = nil,
            allowUserUpdates: Bool? = nil,
            ialValue: String? = nil,
            idvMetadata: Okta.IdentityProviderProperties.IdvMetadata? = nil
        ) {
            self.inquiryTemplateId = inquiryTemplateId
            self.aalValue = aalValue
            self.additionalAmr = additionalAmr
            self.allowDynamicUserMatching = allowDynamicUserMatching
            self.allowUserUpdates = allowUserUpdates
            self.ialValue = ialValue
            self.idvMetadata = idvMetadata
        }
    }
}

extension Okta.IdentityProviderProperties.AdditionalAmr {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sc": .sc
            case "hwk": .hwk
            case "pin": .pin
            case "mfa": .mfa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sc: "sc"
        case .hwk: "hwk"
        case .pin: "pin"
        case .mfa: "mfa"
        case .other(let value): value
        }
    }
}

extension Okta.IdentityProviderProperties {
    public enum AdditionalAmr: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sc
        case hwk
        case pin
        case mfa
        case other(String)
    }
}

extension Okta.IdentityProviderProperties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdvMetadata: Hashable, Sendable, JSON.Coded {
        @Named("vendorDisplayName")
        public var vendorDisplayName: String?
        @Named("termsOfUse")
        public var termsOfUse: String?
        @Named("privacyPolicy")
        public var privacyPolicy: String?

        public init(vendorDisplayName: String? = nil, termsOfUse: String? = nil, privacyPolicy: String? = nil) {
            self.vendorDisplayName = vendorDisplayName
            self.termsOfUse = termsOfUse
            self.privacyPolicy = privacyPolicy
        }
    }
}
