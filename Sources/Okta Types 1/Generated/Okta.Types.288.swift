import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningGroups: Hashable, Sendable, JSON.Coded {
        public var action: Okta.ProvisioningGroups.Action?
        public var assignments: [String]?
        public var filter: [String]?
        @Named("sourceAttributeName")
        public var sourceAttributeName: String?

        public init(action: Okta.ProvisioningGroups.Action? = nil, assignments: [String]? = nil, filter: [String]? = nil, sourceAttributeName: String? = nil) {
            self.action = action
            self.assignments = assignments
            self.filter = filter
            self.sourceAttributeName = sourceAttributeName
        }
    }
}

extension Okta.ProvisioningGroups.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPEND": .append
            case "ASSIGN": .assign
            case "NONE": .none
            case "SYNC": .sync
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "APPEND"
        case .assign: "ASSIGN"
        case .none: "NONE"
        case .sync: "SYNC"
        case .other(let value): value
        }
    }
}

extension Okta.ProvisioningGroups {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case assign
        case none
        case sync
        case other(String)
    }
}
