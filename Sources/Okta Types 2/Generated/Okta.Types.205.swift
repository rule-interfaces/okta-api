public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlRequestAlgorithm: Hashable, Sendable, JSON.Coded {
        public var digest: Okta.SamlRequestAlgorithm.Digest?
        public var signature: Okta.SamlRequestSignatureAlgorithm?

        public init(digest: Okta.SamlRequestAlgorithm.Digest? = nil, signature: Okta.SamlRequestSignatureAlgorithm? = nil) {
            self.digest = digest
            self.signature = signature
        }
    }
}

extension Okta.SamlRequestAlgorithm.Digest {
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

extension Okta.SamlRequestAlgorithm {
    public enum Digest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(String)
    }
}
