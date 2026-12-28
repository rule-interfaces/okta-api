import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordCredentialHash: Hashable, Sendable, JSON.Coded {
        public var algorithm: Okta.PasswordCredentialHash.Algorithm?
        @Named("digestAlgorithm")
        public var digestAlgorithm: Okta.PasswordCredentialHash.DigestAlgorithm?
        @Named("iterationCount")
        public var iterationCount: Int64?
        @Named("keySize")
        public var keySize: Int64?
        public var salt: String?
        @Named("saltOrder")
        public var saltOrder: String?
        public var value: String?
        @Named("workFactor")
        public var workFactor: Int64?

        public init(
            algorithm: Okta.PasswordCredentialHash.Algorithm? = nil,
            digestAlgorithm: Okta.PasswordCredentialHash.DigestAlgorithm? = nil,
            iterationCount: Int64? = nil,
            keySize: Int64? = nil,
            salt: String? = nil,
            saltOrder: String? = nil,
            value: String? = nil,
            workFactor: Int64? = nil
        ) {
            self.algorithm = algorithm
            self.digestAlgorithm = digestAlgorithm
            self.iterationCount = iterationCount
            self.keySize = keySize
            self.salt = salt
            self.saltOrder = saltOrder
            self.value = value
            self.workFactor = workFactor
        }
    }
}

extension Okta.PasswordCredentialHash.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BCRYPT": .bcrypt
            case "MD5": .md5
            case "PBKDF2": .pbkdf2
            case "SHA-1": .sha1
            case "SHA-256": .sha256
            case "SHA-512": .sha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bcrypt: "BCRYPT"
        case .md5: "MD5"
        case .pbkdf2: "PBKDF2"
        case .sha1: "SHA-1"
        case .sha256: "SHA-256"
        case .sha512: "SHA-512"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordCredentialHash.DigestAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHA256_HMAC": .sha256Hmac
            case "SHA512_HMAC": .sha512Hmac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sha256Hmac: "SHA256_HMAC"
        case .sha512Hmac: "SHA512_HMAC"
        case .other(let value): value
        }
    }
}

extension Okta.PasswordCredentialHash {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bcrypt
        case md5
        case pbkdf2
        case sha1
        case sha256
        case sha512
        case other(String)
    }
}

extension Okta.PasswordCredentialHash {
    public enum DigestAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha256Hmac
        case sha512Hmac
        case other(String)
    }
}
