public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamActivateLink: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var method: Okta.LogStreamActivateLink.Method?

        public init(href: String, method: Okta.LogStreamActivateLink.Method? = nil) {
            self.href = href
            self.method = method
        }
    }
}

extension Okta.LogStreamActivateLink.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Okta.LogStreamActivateLink {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
