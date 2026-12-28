import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationCredentialsOAuthClient: Hashable, Sendable, JSON.Coded {
        @Named("autoKeyRotation")
        public var autoKeyRotation: Bool?
        public var clientId: String?
        public var clientSecret: String?
        public var pkceRequired: Bool?
        public var tokenEndpointAuthMethod: Okta.ApplicationCredentialsOAuthClient.TokenEndpointAuthMethod?

        public init(
            autoKeyRotation: Bool? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            pkceRequired: Bool? = nil,
            tokenEndpointAuthMethod: Okta.ApplicationCredentialsOAuthClient.TokenEndpointAuthMethod? = nil
        ) {
            self.autoKeyRotation = autoKeyRotation
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.pkceRequired = pkceRequired
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        }
    }
}

extension Okta.ApplicationCredentialsOAuthClient.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_jwt": .clientSecretJwt
            case "client_secret_post": .clientSecretPost
            case "none": .none
            case "private_key_jwt": .privateKeyJwt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretJwt: "client_secret_jwt"
        case .clientSecretPost: "client_secret_post"
        case .none: "none"
        case .privateKeyJwt: "private_key_jwt"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationCredentialsOAuthClient {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretBasic
        case clientSecretJwt
        case clientSecretPost
        case none
        case privateKeyJwt
        case other(String)
    }
}
