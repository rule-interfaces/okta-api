import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLHookResponse: Hashable, Sendable, JSON.Coded {
        public var commands: [Okta.SAMLHookResponse.Commands]?
        public var error: Okta.SAMLHookResponse.Error?

        public init(commands: [Okta.SAMLHookResponse.Commands]? = nil, error: Okta.SAMLHookResponse.Error? = nil) {
            self.commands = commands
            self.error = error
        }
    }
}

extension Okta.SAMLHookResponse.Commands.Value.Value2 {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.SAMLHookResponse.Commands.Value {
    public enum Value2: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Okta.SAMLHookResponse.Commands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var op: String?
        public var path: String?
        public var value: Okta.SAMLHookResponse.Commands.Value.Value2?

        public init(op: String? = nil, path: String? = nil, value: Okta.SAMLHookResponse.Commands.Value.Value2? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Okta.SAMLHookResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: [Okta.SAMLHookResponse.Commands.Value]?

        public init(type: String? = nil, value: [Okta.SAMLHookResponse.Commands.Value]? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Okta.SAMLHookResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        @Named("errorSummary")
        public var errorSummary: String?

        public init(errorSummary: String? = nil) {
            self.errorSummary = errorSummary
        }
    }
}
