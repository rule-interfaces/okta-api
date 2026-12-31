public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskPolicyRuleActionsObject: Hashable, Sendable, JSON.Coded {
        public var action: Okta.EntityRiskPolicyRuleActionsObject.Action?

        public init(action: Okta.EntityRiskPolicyRuleActionsObject.Action? = nil) {
            self.action = action
        }
    }
}

extension Okta.EntityRiskPolicyRuleActionsObject.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUN_WORKFLOW": .runWorkflow
            case "TERMINATE_ALL_SESSIONS": .terminateAllSessions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runWorkflow: "RUN_WORKFLOW"
        case .terminateAllSessions: "TERMINATE_ALL_SESSIONS"
        case .other(let value): value
        }
    }
}

extension Okta.EntityRiskPolicyRuleActionsObject {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runWorkflow
        case terminateAllSessions
        case other(String)
    }
}
