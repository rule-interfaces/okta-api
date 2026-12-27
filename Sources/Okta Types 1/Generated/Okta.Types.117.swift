public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HrefHints: Hashable, Sendable, JSON.Coded {
        public var allow: [Okta.HrefHints.Allow]?

        public init(allow: [Okta.HrefHints.Allow]? = nil) {
            self.allow = allow
        }
    }
}

extension Okta.HrefHints.Allow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETE": .delete
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delete: "DELETE"
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Okta.HrefHints {
    public enum Allow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delete
        case get
        case post
        case put
        case other(String)
    }
}
