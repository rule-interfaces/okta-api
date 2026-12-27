import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlAssertionEncryption: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("encryptionAlgorithm")
        public var encryptionAlgorithm: String?
        @Named("keyTransportAlgorithm")
        public var keyTransportAlgorithm: Okta.SamlAssertionEncryption.KeyTransportAlgorithm?
        public var x5c: [String]?

        public init(enabled: Bool? = nil, encryptionAlgorithm: String? = nil, keyTransportAlgorithm: Okta.SamlAssertionEncryption.KeyTransportAlgorithm? = nil, x5c: [String]? = nil) {
            self.enabled = enabled
            self.encryptionAlgorithm = encryptionAlgorithm
            self.keyTransportAlgorithm = keyTransportAlgorithm
            self.x5c = x5c
        }
    }
}

extension Okta.SamlAssertionEncryption.KeyTransportAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_OAEP": .rsaOaep
            case "RSA_15": .rsa15
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep: "RSA_OAEP"
        case .rsa15: "RSA_15"
        case .other(let value): value
        }
    }
}

extension Okta.SamlAssertionEncryption {
    public enum KeyTransportAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep
        case rsa15
        case other(String)
    }
}
