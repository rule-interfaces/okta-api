public import JSON
public import Okta_Types_1

extension Okta {
    public enum OAuth2ClientJsonSigningKeyResponse: Hashable, Sendable, JSON.Coded {
        indirect case oAuth2ClientJsonWebKeyRsaResponse(Okta.OAuth2ClientJsonWebKeyRsaResponse)
        indirect case oAuth2ClientJsonWebKeyEcResponse(Okta.OAuth2ClientJsonWebKeyECResponse)
        case other(JSON)
    }
}

extension Okta.OAuth2ClientJsonSigningKeyResponse {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kty"] == .string("RSA") { return .oAuth2ClientJsonWebKeyRsaResponse(try Okta.OAuth2ClientJsonWebKeyRsaResponse.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("EC") { return .oAuth2ClientJsonWebKeyEcResponse(try Okta.OAuth2ClientJsonWebKeyECResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oAuth2ClientJsonWebKeyRsaResponse(let value): try Okta.OAuth2ClientJsonWebKeyRsaResponse.coder.json(value)
                case .oAuth2ClientJsonWebKeyEcResponse(let value): try Okta.OAuth2ClientJsonWebKeyECResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
