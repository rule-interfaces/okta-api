public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulateResultPoliciesItems: Hashable, Sendable, JSON.Coded {
        public var conditions: [Okta.SimulateResultConditions]?
        public var id: String?
        public var name: String?
        public var rules: [Okta.SimulateResultRules]?
        public var status: Okta.SimulateResultPoliciesItems.Status?

        public init(
            conditions: [Okta.SimulateResultConditions]? = nil,
            id: String? = nil,
            name: String? = nil,
            rules: [Okta.SimulateResultRules]? = nil,
            status: Okta.SimulateResultPoliciesItems.Status? = nil
        ) {
            self.conditions = conditions
            self.id = id
            self.name = name
            self.rules = rules
            self.status = status
        }
    }
}

extension Okta.SimulateResultPoliciesItems.Status {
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

extension Okta.SimulateResultPoliciesItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case match
        case notMatch
        case undefined
        case other(String)
    }
}
