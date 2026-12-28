public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulateResultConditions: Hashable, Sendable, JSON.Coded {
        public var status: Okta.SimulateResultConditions.Status?
        public var type: String?

        public init(status: Okta.SimulateResultConditions.Status? = nil, type: String? = nil) {
            self.status = status
            self.type = type
        }
    }
}

extension Okta.SimulateResultConditions.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MATCH": .match
            case "NOT_MATCH": .notMatch
            case "UNDEFINED": .undefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .match: "MATCH"
        case .notMatch: "NOT_MATCH"
        case .undefined: "UNDEFINED"
        case .other(let value): value
        }
    }
}

extension Okta.SimulateResultConditions {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case notMatch
        case undefined
        case other(String)
    }
}
