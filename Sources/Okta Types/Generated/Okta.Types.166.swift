public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenIdConnectApplicationSettingsClientKeys: Hashable, Sendable, JSON.Coded {
        public var keys: [Okta.OpenIdConnectApplicationSettingsClientKeys.Keys]?

        public init(keys: [Okta.OpenIdConnectApplicationSettingsClientKeys.Keys]? = nil) {
            self.keys = keys
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClientKeys.Keys {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Okta.OAuth2ClientJsonSigningKeyResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .oAuth2ClientJsonEncryptionKeyResponse(try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Okta.OAuth2ClientJsonSigningKeyResponse.coder.json(value)
                case .oAuth2ClientJsonEncryptionKeyResponse(let value): try Okta.OAuth2ClientJsonEncryptionKeyResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.OpenIdConnectApplicationSettingsClientKeys {
    public enum Keys: Hashable, Sendable, JSON.Coded {
        indirect case any(Okta.OAuth2ClientJsonSigningKeyResponse)
        indirect case oAuth2ClientJsonEncryptionKeyResponse(Okta.OAuth2ClientJsonEncryptionKeyResponse)
        case other(JSON)
    }
}
