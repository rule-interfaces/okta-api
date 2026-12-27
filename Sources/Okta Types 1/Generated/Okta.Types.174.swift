public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlRelayState: Hashable, Sendable, JSON.Coded {
        public var format: Okta.SamlRelayState.Format?

        public init(format: Okta.SamlRelayState.Format? = nil) {
            self.format = format
        }
    }
}

extension Okta.SamlRelayState.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FROM_URL": .fromUrl
            case "OPAQUE": .opaque
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fromUrl: "FROM_URL"
        case .opaque: "OPAQUE"
        case .other(let value): value
        }
    }
}

extension Okta.SamlRelayState {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fromUrl
        case opaque
        case other(String)
    }
}
