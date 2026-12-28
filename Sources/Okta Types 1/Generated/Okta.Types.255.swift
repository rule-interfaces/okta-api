import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportUsernameObject: Hashable, Sendable, JSON.Coded {
        @Named("usernameFormat")
        public var usernameFormat: Okta.ImportUsernameObject.UsernameFormat
        @Named("userNameExpression")
        public var userNameExpression: String?

        public init(usernameFormat: Okta.ImportUsernameObject.UsernameFormat, userNameExpression: String? = nil) {
            self.usernameFormat = usernameFormat
            self.userNameExpression = userNameExpression
        }
    }
}

extension Okta.ImportUsernameObject.UsernameFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Okta.ImportUsernameObject {
    public enum UsernameFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case custom
        case other(String)
    }
}
