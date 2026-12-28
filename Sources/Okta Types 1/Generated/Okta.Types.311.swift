public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamDeactivateLink: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var method: Okta.LogStreamDeactivateLink.Method?

        public init(href: String, method: Okta.LogStreamDeactivateLink.Method? = nil) {
            self.href = href
            self.method = method
        }
    }
}

extension Okta.LogStreamDeactivateLink.Method {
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

extension Okta.LogStreamDeactivateLink {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
