public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyRecoveryFactorSettings: Hashable, Sendable, JSON.Coded {
        public var status: Okta.PasswordPolicyRecoveryFactorSettings.Status?

        public init(status: Okta.PasswordPolicyRecoveryFactorSettings.Status? = nil) {
            self.status = status
        }
    }
}

extension Okta.PasswordPolicyRecoveryFactorSettings.Status {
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

extension Okta.PasswordPolicyRecoveryFactorSettings {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
