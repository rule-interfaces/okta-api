import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeepMeSignedIn: Hashable, Sendable, JSON.Coded {
        @Named("postAuth")
        public var postAuth: Okta.KeepMeSignedIn.PostAuth?
        @Named("postAuthPromptFrequency")
        public var postAuthPromptFrequency: String?

        public init(postAuth: Okta.KeepMeSignedIn.PostAuth? = nil, postAuthPromptFrequency: String? = nil) {
            self.postAuth = postAuth
            self.postAuthPromptFrequency = postAuthPromptFrequency
        }
    }
}

extension Okta.KeepMeSignedIn.PostAuth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension Okta.KeepMeSignedIn {
    public enum PostAuth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case other(String)
    }
}
