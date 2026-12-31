public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoveryQuestion: Hashable, Sendable, JSON.Coded {
        public var properties: Okta.PasswordPolicyRecoveryQuestionProperties?
        public var status: Okta.PasswordPolicyRecoveryQuestion.Status?

        public init(properties: Okta.PasswordPolicyRecoveryQuestionProperties? = nil, status: Okta.PasswordPolicyRecoveryQuestion.Status? = nil) {
            self.properties = properties
            self.status = status
        }
    }
}

extension Okta.PasswordPolicyRecoveryQuestion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordPolicyRecoveryQuestion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
