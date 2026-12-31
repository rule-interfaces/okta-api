public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlRequestSignatureAlgorithm: Hashable, Sendable, JSON.Coded {
        public var algorithm: Okta.SamlRequestSignatureAlgorithm.Algorithm?
        public var scope: Okta.SamlRequestSignatureAlgorithm.Scope?

        public init(algorithm: Okta.SamlRequestSignatureAlgorithm.Algorithm? = nil, scope: Okta.SamlRequestSignatureAlgorithm.Scope? = nil) {
            self.algorithm = algorithm
            self.scope = scope
        }
    }
}

extension Okta.SamlRequestSignatureAlgorithm.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHA-1": .sha1
            case "SHA-256": .sha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sha1: "SHA-1"
        case .sha256: "SHA-256"
        case .other(let value): value
        }
    }
}

extension Okta.SamlRequestSignatureAlgorithm.Scope {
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

extension Okta.SamlRequestSignatureAlgorithm {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(String)
    }
}

extension Okta.SamlRequestSignatureAlgorithm {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case request
        case other(String)
    }
}
