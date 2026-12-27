import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAUTH2CLIENTCREDENTIALSCREATE: Hashable, Sendable, JSON.Coded {
        public var alias: String
        @Named("authType")
        public var authType: Okta.OAUTH2CLIENTCREDENTIALSCREATE.AuthType
        public var enabled: Bool
        public var host: String
        public var port: Int64
        public var username: String
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String
        public var scopes: [String]
        @Named("tokenEndpoint")
        public var tokenEndpoint: String
        @Named("tokenEndpointAuthMethod")
        public var tokenEndpointAuthMethod: Okta.OAUTH2CLIENTCREDENTIALSCREATE.TokenEndpointAuthMethod
        public var id: String?

        public init(
            alias: String,
            authType: Okta.OAUTH2CLIENTCREDENTIALSCREATE.AuthType,
            enabled: Bool,
            host: String,
            port: Int64,
            username: String,
            clientId: String,
            clientSecret: String,
            scopes: [String],
            tokenEndpoint: String,
            tokenEndpointAuthMethod: Okta.OAUTH2CLIENTCREDENTIALSCREATE.TokenEndpointAuthMethod,
            id: String? = nil
        ) {
            self.alias = alias
            self.authType = authType
            self.enabled = enabled
            self.host = host
            self.port = port
            self.username = username
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.tokenEndpoint = tokenEndpoint
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.id = id
        }
    }
}

extension Okta.OAUTH2CLIENTCREDENTIALSCREATE.AuthType {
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

extension Okta.OAUTH2CLIENTCREDENTIALSCREATE.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLIENT_SECRET_BASIC": .clientSecretBasic
            case "CLIENT_SECRET_POST": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretBasic: "CLIENT_SECRET_BASIC"
        case .clientSecretPost: "CLIENT_SECRET_POST"
        case .other(let value): value
        }
    }
}

extension Okta.OAUTH2CLIENTCREDENTIALSCREATE {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicSmtpAuth
        case oauth2ClientCredentials
        case oauth2JwtBearerGrant
        case other(String)
    }
}

extension Okta.OAUTH2CLIENTCREDENTIALSCREATE {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
