import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlAttributeStatement: Hashable, Sendable, JSON.Coded {
        public var type: Okta.SamlAttributeStatement.TypeValue?
        public var name: String?
        public var namespace: Okta.SamlAttributeStatement.Namespace?
        public var values: [String]?
        @Named("filterType")
        public var filterType: Okta.SamlAttributeStatement.FilterType?
        @Named("filterValue")
        public var filterValue: String?

        public init(
            type: Okta.SamlAttributeStatement.TypeValue? = nil,
            name: String? = nil,
            namespace: Okta.SamlAttributeStatement.Namespace? = nil,
            values: [String]? = nil,
            filterType: Okta.SamlAttributeStatement.FilterType? = nil,
            filterValue: String? = nil
        ) {
            self.type = type
            self.name = name
            self.namespace = namespace
            self.values = values
            self.filterType = filterType
            self.filterValue = filterValue
        }
    }
}

extension Okta.SamlAttributeStatement.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPRESSION": .expression
            case "GROUP": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expression: "EXPRESSION"
        case .group: "GROUP"
        case .other(let value): value
        }
    }
}

extension Okta.SamlAttributeStatement.Namespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "urn:oasis:names:tc:SAML:2.0:attrname-format:basic": .urnOasisNamesTcSaml20AttrnameFormatBasic
            case "urn:oasis:names:tc:SAML:2.0:attrname-format:uri": .urnOasisNamesTcSaml20AttrnameFormatUri
            case "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified": .urnOasisNamesTcSaml20AttrnameFormatUnspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urnOasisNamesTcSaml20AttrnameFormatBasic: "urn:oasis:names:tc:SAML:2.0:attrname-format:basic"
        case .urnOasisNamesTcSaml20AttrnameFormatUri: "urn:oasis:names:tc:SAML:2.0:attrname-format:uri"
        case .urnOasisNamesTcSaml20AttrnameFormatUnspecified: "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified"
        case .other(let value): value
        }
    }
}

extension Okta.SamlAttributeStatement.FilterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTS_WITH": .startsWith
            case "EQUALS": .equals
            case "CONTAINS": .contains
            case "REGEX": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .startsWith: "STARTS_WITH"
        case .equals: "EQUALS"
        case .contains: "CONTAINS"
        case .regex: "REGEX"
        case .other(let value): value
        }
    }
}

extension Okta.SamlAttributeStatement {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expression
        case group
        case other(String)
    }
}

extension Okta.SamlAttributeStatement {
    public enum Namespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urnOasisNamesTcSaml20AttrnameFormatBasic
        case urnOasisNamesTcSaml20AttrnameFormatUri
        case urnOasisNamesTcSaml20AttrnameFormatUnspecified
        case other(String)
    }
}

extension Okta.SamlAttributeStatement {
    public enum FilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startsWith
        case equals
        case contains
        case regex
        case other(String)
    }
}
