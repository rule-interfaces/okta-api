import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupSchemaAttribute: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var `enum`: [Okta.GroupSchemaAttribute.Enum]?
        @Named("externalName")
        public var externalName: String?
        @Named("externalNamespace")
        public var externalNamespace: String?
        public var format: Okta.GroupSchemaAttribute.Format?
        public var items: Okta.UserSchemaAttributeItems?
        public var master: Okta.UserSchemaAttributeMaster?
        @Named("maxLength")
        public var maxLength: Int64?
        @Named("minLength")
        public var minLength: Int64?
        public var mutability: Okta.GroupSchemaAttribute.Mutability?
        @Named("oneOf")
        public var oneOf: [Okta.UserSchemaAttributeEnum]?
        public var permissions: [Okta.UserSchemaAttributePermission]?
        public var required: Bool?
        public var scope: Okta.GroupSchemaAttribute.Scope?
        public var title: String?
        public var type: Okta.GroupSchemaAttribute.TypeValue?
        public var unique: Bool?

        public init(
            description: String? = nil,
            enum: [Okta.GroupSchemaAttribute.Enum]? = nil,
            externalName: String? = nil,
            externalNamespace: String? = nil,
            format: Okta.GroupSchemaAttribute.Format? = nil,
            items: Okta.UserSchemaAttributeItems? = nil,
            master: Okta.UserSchemaAttributeMaster? = nil,
            maxLength: Int64? = nil,
            minLength: Int64? = nil,
            mutability: Okta.GroupSchemaAttribute.Mutability? = nil,
            oneOf: [Okta.UserSchemaAttributeEnum]? = nil,
            permissions: [Okta.UserSchemaAttributePermission]? = nil,
            required: Bool? = nil,
            scope: Okta.GroupSchemaAttribute.Scope? = nil,
            title: String? = nil,
            type: Okta.GroupSchemaAttribute.TypeValue? = nil,
            unique: Bool? = nil
        ) {
            self.description = description
            self.`enum` = `enum`
            self.externalName = externalName
            self.externalNamespace = externalNamespace
            self.format = format
            self.items = items
            self.master = master
            self.maxLength = maxLength
            self.minLength = minLength
            self.mutability = mutability
            self.oneOf = oneOf
            self.permissions = permissions
            self.required = required
            self.scope = scope
            self.title = title
            self.type = type
            self.unique = unique
        }
    }
}

extension Okta.GroupSchemaAttribute.Enum {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.GroupSchemaAttribute.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country-code": .countryCode
            case "date-time": .dateTime
            case "email": .email
            case "encrypted": .encrypted
            case "hashed": .hashed
            case "language-code": .languageCode
            case "locale": .locale
            case "ref-id": .refId
            case "timezone": .timezone
            case "uri": .uri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .countryCode: "country-code"
        case .dateTime: "date-time"
        case .email: "email"
        case .encrypted: "encrypted"
        case .hashed: "hashed"
        case .languageCode: "language-code"
        case .locale: "locale"
        case .refId: "ref-id"
        case .timezone: "timezone"
        case .uri: "uri"
        case .other(let value): value
        }
    }
}

extension Okta.GroupSchemaAttribute.Mutability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMMUTABLE": .immutable
            case "READ_ONLY": .readOnly
            case "READ_WRITE": .readWrite
            case "WRITE_ONLY": .writeOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immutable: "IMMUTABLE"
        case .readOnly: "READ_ONLY"
        case .readWrite: "READ_WRITE"
        case .writeOnly: "WRITE_ONLY"
        case .other(let value): value
        }
    }
}

extension Okta.GroupSchemaAttribute.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "SELF": .`self`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .`self`: "SELF"
        case .other(let value): value
        }
    }
}

extension Okta.GroupSchemaAttribute.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "array": .array
            case "boolean": .boolean
            case "integer": .integer
            case "number": .number
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .array: "array"
        case .boolean: "boolean"
        case .integer: "integer"
        case .number: "number"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension Okta.GroupSchemaAttribute {
    public enum Enum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Okta.GroupSchemaAttribute {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case countryCode
        case dateTime
        case email
        case encrypted
        case hashed
        case languageCode
        case locale
        case refId
        case timezone
        case uri
        case other(String)
    }
}

extension Okta.GroupSchemaAttribute {
    public enum Mutability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immutable
        case readOnly
        case readWrite
        case writeOnly
        case other(String)
    }
}

extension Okta.GroupSchemaAttribute {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case `self`
        case other(String)
    }
}

extension Okta.GroupSchemaAttribute {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case array
        case boolean
        case integer
        case number
        case string
        case other(String)
    }
}
