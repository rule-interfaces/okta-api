import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationCredentialsUsernameTemplate: Hashable, Sendable, JSON.Coded {
        @Named("pushStatus")
        public var pushStatus: Okta.ApplicationCredentialsUsernameTemplate.PushStatus?
        public var template: String?
        public var type: Okta.ApplicationCredentialsUsernameTemplate.TypeValue?
        @Named("userSuffix")
        public var userSuffix: String?

        public init(
            pushStatus: Okta.ApplicationCredentialsUsernameTemplate.PushStatus? = nil,
            template: String? = nil,
            type: Okta.ApplicationCredentialsUsernameTemplate.TypeValue? = nil,
            userSuffix: String? = nil
        ) {
            self.pushStatus = pushStatus
            self.template = template
            self.type = type
            self.userSuffix = userSuffix
        }
    }
}

extension Okta.ApplicationCredentialsUsernameTemplate.PushStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PUSH": .push
            case "DONT_PUSH": .dontPush
            case "NOT_CONFIGURED": .notConfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .push: "PUSH"
        case .dontPush: "DONT_PUSH"
        case .notConfigured: "NOT_CONFIGURED"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationCredentialsUsernameTemplate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "BUILT_IN": .builtIn
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .builtIn: "BUILT_IN"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationCredentialsUsernameTemplate {
    public enum PushStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case dontPush
        case notConfigured
        case other(String)
    }
}

extension Okta.ApplicationCredentialsUsernameTemplate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case builtIn
        case custom
        case other(String)
    }
}
