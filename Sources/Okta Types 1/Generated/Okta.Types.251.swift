public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordSettingObject: Hashable, Sendable, JSON.Coded {
        public var change: Okta.PasswordSettingObject.Change?
        public var seed: Okta.PasswordSettingObject.Seed?
        public var status: Okta.PasswordSettingObject.Status?

        public init(change: Okta.PasswordSettingObject.Change? = nil, seed: Okta.PasswordSettingObject.Seed? = nil, status: Okta.PasswordSettingObject.Status? = nil) {
            self.change = change
            self.seed = seed
            self.status = status
        }
    }
}

extension Okta.PasswordSettingObject.Change {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHANGE": .change
            case "KEEP_EXISTING": .keepExisting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .change: "CHANGE"
        case .keepExisting: "KEEP_EXISTING"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordSettingObject.Seed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OKTA": .okta
            case "RANDOM": .random
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .okta: "OKTA"
        case .random: "RANDOM"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordSettingObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordSettingObject {
    public enum Change: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case change
        case keepExisting
        case other(String)
    }
}

extension Okta.PasswordSettingObject {
    public enum Seed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case okta
        case random
        case other(String)
    }
}

extension Okta.PasswordSettingObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
