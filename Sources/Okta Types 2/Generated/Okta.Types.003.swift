public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WellKnownSSFMetadata: Hashable, Sendable, JSON.Coded {
        public var authorizationSchemes: [Okta.WellKnownSSFMetadataSpecUrn]?
        public var configurationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var defaultSubjects: Okta.WellKnownSSFMetadata.DefaultSubjects?
        public var deliveryMethodsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var issuer: String?
        public var jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var specVersion: String?
        public var verificationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            authorizationSchemes: [Okta.WellKnownSSFMetadataSpecUrn]? = nil,
            configurationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            defaultSubjects: Okta.WellKnownSSFMetadata.DefaultSubjects? = nil,
            deliveryMethodsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            issuer: String? = nil,
            jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            specVersion: String? = nil,
            verificationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.authorizationSchemes = authorizationSchemes
            self.configurationEndpoint = configurationEndpoint
            self.defaultSubjects = defaultSubjects
            self.deliveryMethodsSupported = deliveryMethodsSupported
            self.issuer = issuer
            self.jwksUri = jwksUri
            self.specVersion = specVersion
            self.verificationEndpoint = verificationEndpoint
        }
    }
}

extension Okta.WellKnownSSFMetadata.DefaultSubjects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Okta.WellKnownSSFMetadata {
    public enum DefaultSubjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case other(String)
    }
}
