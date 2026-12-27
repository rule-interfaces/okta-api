public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlResponseSignatureAlgorithm: Hashable, Sendable, JSON.Coded {
        public var algorithm: Okta.SamlResponseSignatureAlgorithm.Algorithm?
        public var scope: Okta.SamlResponseSignatureAlgorithm.Scope?

        public init(algorithm: Okta.SamlResponseSignatureAlgorithm.Algorithm? = nil, scope: Okta.SamlResponseSignatureAlgorithm.Scope? = nil) {
            self.algorithm = algorithm
            self.scope = scope
        }
    }
}

extension Okta.SamlResponseSignatureAlgorithm.Algorithm {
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

extension Okta.SamlResponseSignatureAlgorithm.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "RESPONSE": .response
            case "TOKEN": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .response: "RESPONSE"
        case .token: "TOKEN"
        case .other(let value): value
        }
    }
}

extension Okta.SamlResponseSignatureAlgorithm {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(String)
    }
}

extension Okta.SamlResponseSignatureAlgorithm {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case response
        case token
        case other(String)
    }
}
