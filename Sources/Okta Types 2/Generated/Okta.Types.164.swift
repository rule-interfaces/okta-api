public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyAccountLink: Hashable, Sendable, JSON.Coded {
        public var action: Okta.PolicyAccountLink.Action?
        public var filter: Okta.PolicyAccountLinkFilter?

        public init(action: Okta.PolicyAccountLink.Action? = nil, filter: Okta.PolicyAccountLinkFilter? = nil) {
            self.action = action
            self.filter = filter
        }
    }
}

extension Okta.PolicyAccountLink.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Okta.PolicyAccountLink {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}
