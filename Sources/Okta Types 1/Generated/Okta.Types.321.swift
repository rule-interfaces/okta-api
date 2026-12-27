public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogUserBehavior: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var result: Okta.LogUserBehavior.Result?

        public init(id: String? = nil, name: String? = nil, result: Okta.LogUserBehavior.Result? = nil) {
            self.id = id
            self.name = name
            self.result = result
        }
    }
}

extension Okta.LogUserBehavior.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "POSITIVE": .positive
            case "NEGATIVE": .negative
            case "BAD_REQUEST": .badRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .positive: "POSITIVE"
        case .negative: "NEGATIVE"
        case .badRequest: "BAD_REQUEST"
        case .other(let value): value
        }
    }
}

extension Okta.LogUserBehavior {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case positive
        case negative
        case badRequest
        case other(String)
    }
}
