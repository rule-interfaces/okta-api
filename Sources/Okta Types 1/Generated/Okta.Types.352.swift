public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenIdConnectApplicationNetwork: Hashable, Sendable, JSON.Coded {
        public var connection: Okta.OpenIdConnectApplicationNetwork.Connection
        public var exclude: [String]?
        public var include: [String]?

        public init(connection: Okta.OpenIdConnectApplicationNetwork.Connection, exclude: [String]? = nil, include: [String]? = nil) {
            self.connection = connection
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Okta.OpenIdConnectApplicationNetwork.Connection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANYWHERE": .anywhere
            case "ZONE": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anywhere: "ANYWHERE"
        case .zone: "ZONE"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationNetwork {
    public enum Connection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anywhere
        case zone
        case other(String)
    }
}
