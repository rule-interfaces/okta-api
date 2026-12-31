public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningDeprovisionedCondition: Hashable, Sendable, JSON.Coded {
        public var action: Okta.ProvisioningDeprovisionedCondition.Action?

        public init(action: Okta.ProvisioningDeprovisionedCondition.Action? = nil) {
            self.action = action
        }
    }
}

extension Okta.ProvisioningDeprovisionedCondition.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "REACTIVATE": .reactivate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .reactivate: "REACTIVATE"
        case .other(let value): value
        }
    }
}

extension Okta.ProvisioningDeprovisionedCondition {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case reactivate
        case other(String)
    }
}
