public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordImportResponse: Hashable, Sendable, JSON.Coded {
        public var commands: [Okta.PasswordImportResponse.Commands]?

        public init(commands: [Okta.PasswordImportResponse.Commands]? = nil) {
            self.commands = commands
        }
    }
}

extension Okta.PasswordImportResponse.Commands.Value.Credential {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNVERIFIED": .unverified
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "UNVERIFIED"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordImportResponse.Commands.Value {
    public enum Credential: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension Okta.PasswordImportResponse.Commands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var credential: Okta.PasswordImportResponse.Commands.Value.Credential?

        public init(credential: Okta.PasswordImportResponse.Commands.Value.Credential? = nil) {
            self.credential = credential
        }
    }
}

extension Okta.PasswordImportResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var type: JSON?
        public var value: Okta.PasswordImportResponse.Commands.Value?

        public init(type: JSON? = nil, value: Okta.PasswordImportResponse.Commands.Value? = nil) {
            self.type = type
            self.value = value
        }
    }
}
