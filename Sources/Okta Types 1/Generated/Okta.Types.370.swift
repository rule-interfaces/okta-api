public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningSuspendedCondition: Hashable, Sendable, JSON.Coded {
        public var action: Okta.ProvisioningSuspendedCondition.Action?

        public init(action: Okta.ProvisioningSuspendedCondition.Action? = nil) {
            self.action = action
        }
    }
}

extension Okta.ProvisioningSuspendedCondition.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "UNSUSPEND": .unsuspend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .unsuspend: "UNSUSPEND"
        case .other(let value): value
        }
    }
}

extension Okta.ProvisioningSuspendedCondition {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case unsuspend
        case other(String)
    }
}
