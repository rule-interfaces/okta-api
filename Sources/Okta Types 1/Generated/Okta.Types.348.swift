public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HrefHintsGuidanceObject: Hashable, Sendable, JSON.Coded {
        public var allow: [Okta.HrefHintsGuidanceObject.Allow]?
        public var guidance: [String]?

        public init(allow: [Okta.HrefHintsGuidanceObject.Allow]? = nil, guidance: [String]? = nil) {
            self.allow = allow
            self.guidance = guidance
        }
    }
}

extension Okta.HrefHintsGuidanceObject.Allow {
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

extension Okta.HrefHintsGuidanceObject {
    public enum Allow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delete
        case get
        case post
        case put
        case other(String)
    }
}
