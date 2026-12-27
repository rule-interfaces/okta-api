public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ClientJsonSigningKeyRequest: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var use: String?
        public var e: String?
        public var kty: Okta.OAuth2ClientJsonSigningKeyRequest.Kty?
        public var n: String?
        public var kid: String?
        public var status: Okta.OAuth2ClientJsonSigningKeyRequest.Status?
        public var x: String?
        public var y: String?

        public init(
            alg: String? = nil,
            use: String? = nil,
            e: String? = nil,
            kty: Okta.OAuth2ClientJsonSigningKeyRequest.Kty? = nil,
            n: String? = nil,
            kid: String? = nil,
            status: Okta.OAuth2ClientJsonSigningKeyRequest.Status? = nil,
            x: String? = nil,
            y: String? = nil
        ) {
            self.alg = alg
            self.use = use
            self.e = e
            self.kty = kty
            self.n = n
            self.kid = kid
            self.status = status
            self.x = x
            self.y = y
        }
    }
}

extension Okta.OAuth2ClientJsonSigningKeyRequest.Kty {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA": .rsa
            case "EC": .ec
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa: "RSA"
        case .ec: "EC"
        case .other(let value): value
        }
    }
}

extension Okta.OAuth2ClientJsonSigningKeyRequest.Status {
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

extension Okta.OAuth2ClientJsonSigningKeyRequest {
    public enum Kty: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa
        case ec
        case other(String)
    }
}

extension Okta.OAuth2ClientJsonSigningKeyRequest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
