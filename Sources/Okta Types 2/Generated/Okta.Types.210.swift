import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaAttribute: Hashable, Sendable, JSON.Coded {
        public var `default`: Okta.UserSchemaAttribute.Default?
        public var description: String?
        public var `enum`: [Okta.UserSchemaAttribute.Enum]?
        @Named("externalName")
        public var externalName: String?
        @Named("externalNamespace")
        public var externalNamespace: String?
        public var format: Okta.UserSchemaAttribute.Format?
        public var master: Okta.UserSchemaAttributeMaster?
        @Named("maxLength")
        public var maxLength: Int64?
        @Named("minLength")
        public var minLength: Int64?
        public var mutability: Okta.UserSchemaAttribute.Mutability?
        @Named("oneOf")
        public var oneOf: [Okta.UserSchemaAttributeEnum]?
        public var pattern: String?
        public var permissions: [Okta.UserSchemaAttributePermission]?
        public var required: Bool?
        public var scope: Okta.UserSchemaAttribute.Scope?
        public var title: String?
        public var type: Okta.UserSchemaAttribute.TypeValue?
        public var unique: Bool?

        public init(
            default: Okta.UserSchemaAttribute.Default? = nil,
            description: String? = nil,
            enum: [Okta.UserSchemaAttribute.Enum]? = nil,
            externalName: String? = nil,
            externalNamespace: String? = nil,
            format: Okta.UserSchemaAttribute.Format? = nil,
            master: Okta.UserSchemaAttributeMaster? = nil,
            maxLength: Int64? = nil,
            minLength: Int64? = nil,
            mutability: Okta.UserSchemaAttribute.Mutability? = nil,
            oneOf: [Okta.UserSchemaAttributeEnum]? = nil,
            pattern: String? = nil,
            permissions: [Okta.UserSchemaAttributePermission]? = nil,
            required: Bool? = nil,
            scope: Okta.UserSchemaAttribute.Scope? = nil,
            title: String? = nil,
            type: Okta.UserSchemaAttribute.TypeValue? = nil,
            unique: Bool? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.externalName = externalName
            self.externalNamespace = externalNamespace
            self.format = format
            self.master = master
            self.maxLength = maxLength
            self.minLength = minLength
            self.mutability = mutability
            self.oneOf = oneOf
            self.pattern = pattern
            self.permissions = permissions
            self.required = required
            self.scope = scope
            self.title = title
            self.type = type
            self.unique = unique
        }
    }
}

extension Okta.UserSchemaAttribute.Default {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .object(let value): try JSON.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.UserSchemaAttribute.Enum {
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

extension Okta.UserSchemaAttribute.Format {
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

extension Okta.UserSchemaAttribute.Mutability {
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

extension Okta.UserSchemaAttribute.Scope {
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

extension Okta.UserSchemaAttribute.TypeValue {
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

extension Okta.UserSchemaAttribute {
    public enum Default: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case integer(Int64)
        indirect case list([JSON])
        indirect case object(JSON)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Okta.UserSchemaAttribute {
    public enum Enum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Okta.UserSchemaAttribute {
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

extension Okta.UserSchemaAttribute {
    public enum Mutability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immutable
        case readOnly
        case readWrite
        case writeOnly
        case other(String)
    }
}

extension Okta.UserSchemaAttribute {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case `self`
        case other(String)
    }
}

extension Okta.UserSchemaAttribute {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case array
        case boolean
        case integer
        case number
        case string
        case other(String)
    }
}
