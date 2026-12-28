public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcRequestSignatureAlgorithm: Hashable, Sendable, JSON.Coded {
        public var algorithm: Okta.OidcRequestSignatureAlgorithm.Algorithm?
        public var scope: Okta.OidcRequestSignatureAlgorithm.Scope?

        public init(algorithm: Okta.OidcRequestSignatureAlgorithm.Algorithm? = nil, scope: Okta.OidcRequestSignatureAlgorithm.Scope? = nil) {
            self.algorithm = algorithm
            self.scope = scope
        }
    }
}

extension Okta.OidcRequestSignatureAlgorithm.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension Okta.OidcRequestSignatureAlgorithm.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "REQUEST": .request
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .request: "REQUEST"
        case .other(let value): value
        }
    }
}

extension Okta.OidcRequestSignatureAlgorithm {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension Okta.OidcRequestSignatureAlgorithm {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case request
        case other(String)
    }
}
