public import JSON

extension Okta {
    public enum BaseEmailServer: Hashable, Sendable, JSON.Coded {
        indirect case basicSmtpAuth(Okta.BASICSMTPAUTH)
        indirect case oauth2ClientCredentials(Okta.OAUTH2CLIENTCREDENTIALS)
        indirect case oauth2JwtBearerGrant(Okta.OAUTH2JWTBEARERGRANT)
        case other(JSON)
    }
}

extension Okta.BaseEmailServer {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authType"] == .string("BASIC_SMTP_AUTH") { return .basicSmtpAuth(try Okta.BASICSMTPAUTH.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_CLIENT_CREDENTIALS") { return .oauth2ClientCredentials(try Okta.OAUTH2CLIENTCREDENTIALS.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_JWT_BEARER_GRANT") { return .oauth2JwtBearerGrant(try Okta.OAUTH2JWTBEARERGRANT.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basicSmtpAuth(let value): try Okta.BASICSMTPAUTH.coder.json(value)
                case .oauth2ClientCredentials(let value): try Okta.OAUTH2CLIENTCREDENTIALS.coder.json(value)
                case .oauth2JwtBearerGrant(let value): try Okta.OAUTH2JWTBEARERGRANT.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
