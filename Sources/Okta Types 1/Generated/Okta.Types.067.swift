import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserImportResponse: Hashable, Sendable, JSON.Coded {
        public var commands: [Okta.UserImportResponse.Commands]?
        public var error: Okta.UserImportResponse.Error?

        public init(commands: [Okta.UserImportResponse.Commands]? = nil, error: Okta.UserImportResponse.Error? = nil) {
            self.commands = commands
            self.error = error
        }
    }
}

extension Okta.UserImportResponse.Commands.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "com.okta.appUser.profile.update": .comOktaAppUserProfileUpdate
            case "com.okta.user.profile.update": .comOktaUserProfileUpdate
            case "com.okta.action.update": .comOktaActionUpdate
            case "com.okta.user.update": .comOktaUserUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comOktaAppUserProfileUpdate: "com.okta.appUser.profile.update"
        case .comOktaUserProfileUpdate: "com.okta.user.profile.update"
        case .comOktaActionUpdate: "com.okta.action.update"
        case .comOktaUserUpdate: "com.okta.user.update"
        case .other(let value): value
        }
    }
}

extension Okta.UserImportResponse.Commands {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comOktaAppUserProfileUpdate
        case comOktaUserProfileUpdate
        case comOktaActionUpdate
        case comOktaUserUpdate
        case other(String)
    }
}

extension Okta.UserImportResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var type: Okta.UserImportResponse.Commands.TypeValue?
        public var value: [String: String]?

        public init(type: Okta.UserImportResponse.Commands.TypeValue? = nil, value: [String: String]? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Okta.UserImportResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        @Named("errorSummary")
        public var errorSummary: String?

        public init(errorSummary: String? = nil) {
            self.errorSummary = errorSummary
        }
    }
}
