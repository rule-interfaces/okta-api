import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAUTH2JWTBEARERGRANTCREATE: Hashable, Sendable, JSON.Coded {
        public var alias: String
        @Named("authType")
        public var authType: Okta.OAUTH2JWTBEARERGRANTCREATE.AuthType
        public var enabled: Bool
        public var host: String
        public var port: Int64
        public var username: String
        public var audience: String
        @Named("clientId")
        public var clientId: String
        public var issuer: String
        @Named("keyId")
        public var keyId: String
        @Named("privateKey")
        public var privateKey: String
        public var scopes: [String]
        @Named("signingAlgorithm")
        public let signingAlgorithm: Okta.OAUTH2JWTBEARERGRANTCREATE.SigningAlgorithm
        public var subject: String
        @Named("tokenEndpoint")
        public var tokenEndpoint: String
        public var id: String?

        public init(
            alias: String,
            authType: Okta.OAUTH2JWTBEARERGRANTCREATE.AuthType,
            enabled: Bool,
            host: String,
            port: Int64,
            username: String,
            audience: String,
            clientId: String,
            issuer: String,
            keyId: String,
            privateKey: String,
            scopes: [String],
            subject: String,
            tokenEndpoint: String,
            id: String? = nil
        ) {
            self.alias = alias
            self.authType = authType
            self.enabled = enabled
            self.host = host
            self.port = port
            self.username = username
            self.audience = audience
            self.clientId = clientId
            self.issuer = issuer
            self.keyId = keyId
            self.privateKey = privateKey
            self.scopes = scopes
            self.subject = subject
            self.tokenEndpoint = tokenEndpoint
            self.id = id
            self.signingAlgorithm = .rs256
        }

        private init(
            alias: String,
            authType: Okta.OAUTH2JWTBEARERGRANTCREATE.AuthType,
            enabled: Bool,
            host: String,
            port: Int64,
            username: String,
            audience: String,
            clientId: String,
            issuer: String,
            keyId: String,
            privateKey: String,
            scopes: [String],
            signingAlgorithm: Okta.OAUTH2JWTBEARERGRANTCREATE.SigningAlgorithm,
            subject: String,
            tokenEndpoint: String,
            id: String?
        ) {
            self.alias = alias
            self.authType = authType
            self.enabled = enabled
            self.host = host
            self.port = port
            self.username = username
            self.audience = audience
            self.clientId = clientId
            self.issuer = issuer
            self.keyId = keyId
            self.privateKey = privateKey
            self.scopes = scopes
            self.signingAlgorithm = signingAlgorithm
            self.subject = subject
            self.tokenEndpoint = tokenEndpoint
            self.id = id
        }
    }
}

extension Okta.OAUTH2JWTBEARERGRANTCREATE.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_SMTP_AUTH": .basicSmtpAuth
            case "OAUTH2_CLIENT_CREDENTIALS": .oauth2ClientCredentials
            case "OAUTH2_JWT_BEARER_GRANT": .oauth2JwtBearerGrant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicSmtpAuth: "BASIC_SMTP_AUTH"
        case .oauth2ClientCredentials: "OAUTH2_CLIENT_CREDENTIALS"
        case .oauth2JwtBearerGrant: "OAUTH2_JWT_BEARER_GRANT"
        case .other(let value): value
        }
    }
}

extension Okta.OAUTH2JWTBEARERGRANTCREATE.SigningAlgorithm {
    public var description: String { rawValue }
}

extension Okta.OAUTH2JWTBEARERGRANTCREATE {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicSmtpAuth
        case oauth2ClientCredentials
        case oauth2JwtBearerGrant
        case other(String)
    }
}

extension Okta.OAUTH2JWTBEARERGRANTCREATE {
    public enum SigningAlgorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rs256 = "RS256"
    }
}
