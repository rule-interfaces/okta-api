import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SloParticipate: Hashable, Sendable, JSON.Coded {
        @Named("bindingType")
        public var bindingType: Okta.SloParticipate.BindingType?
        public var enabled: Bool?
        @Named("logoutRequestUrl")
        public var logoutRequestUrl: String?
        @Named("sessionIndexRequired")
        public var sessionIndexRequired: Bool?

        public init(bindingType: Okta.SloParticipate.BindingType? = nil, enabled: Bool? = nil, logoutRequestUrl: String? = nil, sessionIndexRequired: Bool? = nil) {
            self.bindingType = bindingType
            self.enabled = enabled
            self.logoutRequestUrl = logoutRequestUrl
            self.sessionIndexRequired = sessionIndexRequired
        }
    }
}

extension Okta.SloParticipate.BindingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "REDIRECT": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .redirect: "REDIRECT"
        case .other(let value): value
        }
    }
}

extension Okta.SloParticipate {
    public enum BindingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case redirect
        case other(String)
    }
}
