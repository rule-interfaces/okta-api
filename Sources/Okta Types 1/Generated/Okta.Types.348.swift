public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsrSelfHrefHints: Hashable, Sendable, JSON.Coded {
        public var allow: [Okta.CsrSelfHrefHints.Allow]?

        public init(allow: [Okta.CsrSelfHrefHints.Allow]? = nil) {
            self.allow = allow
        }
    }
}

extension Okta.CsrSelfHrefHints.Allow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension Okta.CsrSelfHrefHints {
    public enum Allow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case delete
        case other(String)
    }
}
