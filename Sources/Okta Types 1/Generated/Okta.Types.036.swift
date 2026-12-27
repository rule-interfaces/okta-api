import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BASICSMTPAUTHCREATE: Hashable, Sendable, JSON.Coded {
        public var alias: String
        @Named("authType")
        public var authType: Okta.BASICSMTPAUTHCREATE.AuthType
        public var enabled: Bool
        public var host: String
        public var port: Int64
        public var username: String
        public var password: String
        public var id: String?

        public init(alias: String, authType: Okta.BASICSMTPAUTHCREATE.AuthType, enabled: Bool, host: String, port: Int64, username: String, password: String, id: String? = nil) {
            self.alias = alias
            self.authType = authType
            self.enabled = enabled
            self.host = host
            self.port = port
            self.username = username
            self.password = password
            self.id = id
        }
    }
}

extension Okta.BASICSMTPAUTHCREATE.AuthType {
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

extension Okta.BASICSMTPAUTHCREATE {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicSmtpAuth
        case oauth2ClientCredentials
        case oauth2JwtBearerGrant
        case other(String)
    }
}
