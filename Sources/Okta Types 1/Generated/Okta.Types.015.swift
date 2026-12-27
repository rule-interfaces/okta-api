public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonPatchOperation: Hashable, Sendable, JSON.Coded {
        public var op: Okta.JsonPatchOperation.Op?
        public var path: String?
        public var value: JSON?

        public init(op: Okta.JsonPatchOperation.Op? = nil, path: String? = nil, value: JSON? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Okta.JsonPatchOperation.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "remove": .remove
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .remove: "remove"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension Okta.JsonPatchOperation {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case remove
        case replace
        case other(String)
    }
}
