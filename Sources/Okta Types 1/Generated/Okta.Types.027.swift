public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSettings: Hashable, Sendable, JSON.Coded {
        public var recipients: Okta.EmailSettings.Recipients

        public init(recipients: Okta.EmailSettings.Recipients) {
            self.recipients = recipients
        }
    }
}

extension Okta.EmailSettings.Recipients {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_USERS": .allUsers
            case "ADMINS_ONLY": .adminsOnly
            case "NO_USERS": .noUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allUsers: "ALL_USERS"
        case .adminsOnly: "ADMINS_ONLY"
        case .noUsers: "NO_USERS"
        case .other(let value): value
        }
    }
}

extension Okta.EmailSettings {
    public enum Recipients: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allUsers
        case adminsOnly
        case noUsers
        case other(String)
    }
}
