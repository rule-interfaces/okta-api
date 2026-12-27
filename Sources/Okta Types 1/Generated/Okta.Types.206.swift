public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAuthSessionFailureActionsObject: Hashable, Sendable, JSON.Coded {
        public var action: Okta.PostAuthSessionFailureActionsObject.Action?

        public init(action: Okta.PostAuthSessionFailureActionsObject.Action? = nil) {
            self.action = action
        }
    }
}

extension Okta.PostAuthSessionFailureActionsObject.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUN_WORKFLOW": .runWorkflow
            case "TERMINATE_SESSION": .terminateSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runWorkflow: "RUN_WORKFLOW"
        case .terminateSession: "TERMINATE_SESSION"
        case .other(let value): value
        }
    }
}

extension Okta.PostAuthSessionFailureActionsObject {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runWorkflow
        case terminateSession
        case other(String)
    }
}
