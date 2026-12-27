import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAUTH2CLIENTCREDENTIALS: Hashable, Sendable, JSON.Coded {
        @Named("authType")
        public var authType: Okta.OAUTH2CLIENTCREDENTIALS.AuthType
        public var alias: String?
        public var enabled: Bool?
        public var host: String?
        public var id: String?
        public var port: Int64?
        public var username: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?
        public var scopes: [String]?
        @Named("tokenEndpoint")
        public var tokenEndpoint: String?
        @Named("tokenEndpointAuthMethod")
        public var tokenEndpointAuthMethod: Okta.OAUTH2CLIENTCREDENTIALS.TokenEndpointAuthMethod?

        public init(
            authType: Okta.OAUTH2CLIENTCREDENTIALS.AuthType,
            alias: String? = nil,
            enabled: Bool? = nil,
            host: String? = nil,
            id: String? = nil,
            port: Int64? = nil,
            username: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            scopes: [String]? = nil,
            tokenEndpoint: String? = nil,
            tokenEndpointAuthMethod: Okta.OAUTH2CLIENTCREDENTIALS.TokenEndpointAuthMethod? = nil
        ) {
            self.authType = authType
            self.alias = alias
            self.enabled = enabled
            self.host = host
            self.id = id
            self.port = port
            self.username = username
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.tokenEndpoint = tokenEndpoint
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        }
    }
}

extension Okta.OAUTH2CLIENTCREDENTIALS.AuthType {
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

extension Okta.OAUTH2CLIENTCREDENTIALS.TokenEndpointAuthMethod {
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

extension Okta.OAUTH2CLIENTCREDENTIALS {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicSmtpAuth
        case oauth2ClientCredentials
        case oauth2JwtBearerGrant
        case other(String)
    }
}

extension Okta.OAUTH2CLIENTCREDENTIALS {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
