public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulateResultRules: Hashable, Sendable, JSON.Coded {
        public var conditions: [Okta.SimulateResultConditions]?
        public var id: String?
        public var name: String?
        public var status: Okta.SimulateResultRules.Status?

        public init(conditions: [Okta.SimulateResultConditions]? = nil, id: String? = nil, name: String? = nil, status: Okta.SimulateResultRules.Status? = nil) {
            self.conditions = conditions
            self.id = id
            self.name = name
            self.status = status
        }
    }
}

extension Okta.SimulateResultRules.Status {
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

extension Okta.SimulateResultRules {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case notMatch
        case undefined
        case other(String)
    }
}
