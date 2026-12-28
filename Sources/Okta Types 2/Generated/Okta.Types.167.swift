import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicySubject: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        @Named("matchAttribute")
        public var matchAttribute: String?
        @Named("matchType")
        public var matchType: Okta.PolicySubject.MatchType?
        @Named("userNameTemplate")
        public var userNameTemplate: Okta.PolicyUserNameTemplate?

        public init(filter: String? = nil, matchAttribute: String? = nil, matchType: Okta.PolicySubject.MatchType? = nil, userNameTemplate: Okta.PolicyUserNameTemplate? = nil) {
            self.filter = filter
            self.matchAttribute = matchAttribute
            self.matchType = matchType
            self.userNameTemplate = userNameTemplate
        }
    }
}

extension Okta.PolicySubject.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM_ATTRIBUTE": .customAttribute
            case "EMAIL": .email
            case "USERNAME": .username
            case "USERNAME_OR_EMAIL": .usernameOrEmail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customAttribute: "CUSTOM_ATTRIBUTE"
        case .email: "EMAIL"
        case .username: "USERNAME"
        case .usernameOrEmail: "USERNAME_OR_EMAIL"
        case .other(let value): value
        }
    }
}

extension Okta.PolicySubject {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customAttribute
        case email
        case username
        case usernameOrEmail
        case other(String)
    }
}
