public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ClientJsonEncryptionKeyRequest: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var e: String?
        public var kty: String?
        public var n: String?
        public var use: String?
        public var kid: String?
        public var status: Okta.OAuth2ClientJsonEncryptionKeyRequest.Status?

        public init(
            alg: String? = nil,
            e: String? = nil,
            kty: String? = nil,
            n: String? = nil,
            use: String? = nil,
            kid: String? = nil,
            status: Okta.OAuth2ClientJsonEncryptionKeyRequest.Status? = nil
        ) {
            self.alg = alg
            self.e = e
            self.kty = kty
            self.n = n
            self.use = use
            self.kid = kid
            self.status = status
        }
    }
}

extension Okta.OAuth2ClientJsonEncryptionKeyRequest.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2ClientJsonEncryptionKeyRequest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
