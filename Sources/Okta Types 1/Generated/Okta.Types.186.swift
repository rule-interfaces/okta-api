public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenProtocolRequest: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var grantType: Okta.TokenProtocolRequest.GrantType?
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var responseMode: Okta.TokenProtocolRequest.ResponseMode?
        public var responseType: Okta.TokenProtocolRequest.ResponseType?
        public var scope: String?
        public var state: String?

        public init(
            clientId: String? = nil,
            grantType: Okta.TokenProtocolRequest.GrantType? = nil,
            redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            responseMode: Okta.TokenProtocolRequest.ResponseMode? = nil,
            responseType: Okta.TokenProtocolRequest.ResponseType? = nil,
            scope: String? = nil,
            state: String? = nil
        ) {
            self.clientId = clientId
            self.grantType = grantType
            self.redirectUri = redirectUri
            self.responseMode = responseMode
            self.responseType = responseType
            self.scope = scope
            self.state = state
        }
    }
}

extension Okta.TokenProtocolRequest.GrantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "client_credentials": .clientCredentials
            case "implicit": .implicit
            case "interaction_code": .interactionCode
            case "password": .password
            case "refresh_token": .refreshToken
            case "urn:ietf:params:oauth:grant-type:device_code": .urnIetfParamsOauthGrantTypeDeviceCode
            case "urn:ietf:params:oauth:grant-type:jwt-bearer": .urnIetfParamsOauthGrantTypeJwtBearer
            case "urn:ietf:params:oauth:grant-type:saml2-bearer": .urnIetfParamsOauthGrantTypeSaml2Bearer
            case "urn:ietf:params:oauth:grant-type:token-exchange": .urnIetfParamsOauthGrantTypeTokenExchange
            case "urn:openid:params:grant-type:ciba": .urnOpenidParamsGrantTypeCiba
            case "urn:okta:params:oauth:grant-type:otp": .urnOktaParamsOauthGrantTypeOtp
            case "urn:okta:params:oauth:grant-type:oob": .urnOktaParamsOauthGrantTypeOob
            case "http://auth0.com/oauth/grant-type/mfa-otp": .httpAuth0ComOauthGrantTypeMfaOtp
            case "http://auth0.com/oauth/grant-type/mfa-oob": .httpAuth0ComOauthGrantTypeMfaOob
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .clientCredentials: "client_credentials"
        case .implicit: "implicit"
        case .interactionCode: "interaction_code"
        case .password: "password"
        case .refreshToken: "refresh_token"
        case .urnIetfParamsOauthGrantTypeDeviceCode: "urn:ietf:params:oauth:grant-type:device_code"
        case .urnIetfParamsOauthGrantTypeJwtBearer: "urn:ietf:params:oauth:grant-type:jwt-bearer"
        case .urnIetfParamsOauthGrantTypeSaml2Bearer: "urn:ietf:params:oauth:grant-type:saml2-bearer"
        case .urnIetfParamsOauthGrantTypeTokenExchange: "urn:ietf:params:oauth:grant-type:token-exchange"
        case .urnOpenidParamsGrantTypeCiba: "urn:openid:params:grant-type:ciba"
        case .urnOktaParamsOauthGrantTypeOtp: "urn:okta:params:oauth:grant-type:otp"
        case .urnOktaParamsOauthGrantTypeOob: "urn:okta:params:oauth:grant-type:oob"
        case .httpAuth0ComOauthGrantTypeMfaOtp: "http://auth0.com/oauth/grant-type/mfa-otp"
        case .httpAuth0ComOauthGrantTypeMfaOob: "http://auth0.com/oauth/grant-type/mfa-oob"
        case .other(let value): value
        }
    }
}

extension Okta.TokenProtocolRequest.ResponseMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "form_post": .formPost
            case "fragment": .fragment
            case "okta_post_message": .oktaPostMessage
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .formPost: "form_post"
        case .fragment: "fragment"
        case .oktaPostMessage: "okta_post_message"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension Okta.TokenProtocolRequest.ResponseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "id_token": .idToken
            case "token": .token
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .idToken: "id_token"
        case .token: "token"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Okta.TokenProtocolRequest {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case clientCredentials
        case implicit
        case interactionCode
        case password
        case refreshToken
        case urnIetfParamsOauthGrantTypeDeviceCode
        case urnIetfParamsOauthGrantTypeJwtBearer
        case urnIetfParamsOauthGrantTypeSaml2Bearer
        case urnIetfParamsOauthGrantTypeTokenExchange
        case urnOpenidParamsGrantTypeCiba
        case urnOktaParamsOauthGrantTypeOtp
        case urnOktaParamsOauthGrantTypeOob
        case httpAuth0ComOauthGrantTypeMfaOtp
        case httpAuth0ComOauthGrantTypeMfaOob
        case other(String)
    }
}

extension Okta.TokenProtocolRequest {
    public enum ResponseMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case formPost
        case fragment
        case oktaPostMessage
        case query
        case other(String)
    }
}

extension Okta.TokenProtocolRequest {
    public enum ResponseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case idToken
        case token
        case none
        case other(String)
    }
}
