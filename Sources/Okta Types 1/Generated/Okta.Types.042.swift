import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAUTH2JWTBEARERGRANT: Hashable, Sendable, JSON.Coded {
        @Named("authType")
        public var authType: Okta.OAUTH2JWTBEARERGRANT.AuthType
        public var alias: String?
        public var enabled: Bool?
        public var host: String?
        public var id: String?
        public var port: Int64?
        public var username: String?
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var issuer: String?
        @Named("keyId")
        public var keyId: String?
        @Named("privateKey")
        public var privateKey: String?
        public var scopes: [String]?
        @Named("signingAlgorithm")
        public var signingAlgorithm: String?
        public var subject: String?
        @Named("tokenEndpoint")
        public var tokenEndpoint: String?

        public init(
            authType: Okta.OAUTH2JWTBEARERGRANT.AuthType,
            alias: String? = nil,
            enabled: Bool? = nil,
            host: String? = nil,
            id: String? = nil,
            port: Int64? = nil,
            username: String? = nil,
            audience: String? = nil,
            clientId: String? = nil,
            issuer: String? = nil,
            keyId: String? = nil,
            privateKey: String? = nil,
            scopes: [String]? = nil,
            signingAlgorithm: String? = nil,
            subject: String? = nil,
            tokenEndpoint: String? = nil
        ) {
            self.authType = authType
            self.alias = alias
            self.enabled = enabled
            self.host = host
            self.id = id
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
        }
    }
}

extension Okta.OAUTH2JWTBEARERGRANT.AuthType {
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

extension Okta.OAUTH2JWTBEARERGRANT {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicSmtpAuth
        case oauth2ClientCredentials
        case oauth2JwtBearerGrant
        case other(String)
    }
}
