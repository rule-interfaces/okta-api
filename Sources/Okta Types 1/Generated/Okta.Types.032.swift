public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var action: Okta.Parameters.Action
        public var attribute: String
        public var values: [String]

        public init(action: Okta.Parameters.Action, attribute: String, values: [String]) {
            self.action = action
            self.attribute = attribute
            self.values = values
        }
    }
}

extension Okta.Parameters.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "REMOVE": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .remove: "REMOVE"
        case .other(let value): value
        }
    }
}

extension Okta.Parameters {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case other(String)
    }
}
