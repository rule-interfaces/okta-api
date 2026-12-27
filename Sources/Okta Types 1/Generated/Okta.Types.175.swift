import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlSettings: Hashable, Sendable, JSON.Coded {
        @Named("honorPersistentNameId")
        public var honorPersistentNameId: Bool?
        @Named("nameFormat")
        public var nameFormat: Okta.SamlSettings.NameFormat?
        @Named("participateSlo")
        public var participateSlo: Bool?
        @Named("sendApplicationContext")
        public var sendApplicationContext: Bool?

        public init(honorPersistentNameId: Bool? = nil, nameFormat: Okta.SamlSettings.NameFormat? = nil, participateSlo: Bool? = nil, sendApplicationContext: Bool? = nil) {
            self.honorPersistentNameId = honorPersistentNameId
            self.nameFormat = nameFormat
            self.participateSlo = participateSlo
            self.sendApplicationContext = sendApplicationContext
        }
    }
}

extension Okta.SamlSettings.NameFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress": .urnOasisNamesTcSaml11NameidFormatEmailAddress
            case "urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified": .urnOasisNamesTcSaml11NameidFormatUnspecified
            case "urn:oasis:names:tc:SAML:2.0:nameid-format:persistent": .urnOasisNamesTcSaml20NameidFormatPersistent
            case "urn:oasis:names:tc:SAML:2.0:nameid-format:transient": .urnOasisNamesTcSaml20NameidFormatTransient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urnOasisNamesTcSaml11NameidFormatEmailAddress: "urn:oasis:names:tc:SAML:1.1:nameid-format:emailAddress"
        case .urnOasisNamesTcSaml11NameidFormatUnspecified: "urn:oasis:names:tc:SAML:1.1:nameid-format:unspecified"
        case .urnOasisNamesTcSaml20NameidFormatPersistent: "urn:oasis:names:tc:SAML:2.0:nameid-format:persistent"
        case .urnOasisNamesTcSaml20NameidFormatTransient: "urn:oasis:names:tc:SAML:2.0:nameid-format:transient"
        case .other(let value): value
        }
    }
}

extension Okta.SamlSettings {
    public enum NameFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urnOasisNamesTcSaml11NameidFormatEmailAddress
        case urnOasisNamesTcSaml11NameidFormatUnspecified
        case urnOasisNamesTcSaml20NameidFormatPersistent
        case urnOasisNamesTcSaml20NameidFormatTransient
        case other(String)
    }
}
