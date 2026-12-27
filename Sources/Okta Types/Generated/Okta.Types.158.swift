public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenIdConnectApplicationSettingsClient: Hashable, Sendable, JSON.Coded {
        public var grantTypes: [Okta.OpenIdConnectApplicationSettingsClient.GrantTypes]
        public var applicationType: Okta.OpenIdConnectApplicationSettingsClient.ApplicationType?
        public var backchannelAuthenticationRequestSigningAlg: Okta.OpenIdConnectApplicationSettingsClient.BackchannelAuthenticationRequestSigningAlg?
        public var backchannelCustomAuthenticatorId: String?
        public var backchannelTokenDeliveryMode: Okta.OpenIdConnectApplicationSettingsClient.BackchannelTokenDeliveryMode?
        public var clientUri: String?
        public var consentMethod: Okta.OpenIdConnectApplicationSettingsClient.ConsentMethod?
        public var dpopBoundAccessTokens: Bool?
        public var frontchannelLogoutSessionRequired: Bool?
        public var frontchannelLogoutUri: String?
        public var idTokenEncryptedResponseAlg: Okta.OpenIdConnectApplicationSettingsClient.IdTokenEncryptedResponseAlg?
        public var idpInitiatedLogin: Okta.OpenIdConnectApplicationIdpInitiatedLogin?
        public var initiateLoginUri: String?
        public var issuerMode: Okta.OpenIdConnectApplicationSettingsClient.IssuerMode?
        public var jwks: Okta.OpenIdConnectApplicationSettingsClientKeys?
        public var jwksUri: String?
        public var logoUri: String?
        public var network: Okta.OpenIdConnectApplicationNetwork?
        public var participateSlo: Bool?
        public var policyUri: String?
        public var postLogoutRedirectUris: [String]?
        public var redirectUris: [String]?
        public var refreshToken: Okta.OpenIdConnectApplicationSettingsRefreshToken?
        public var requestObjectSigningAlg: Okta.OpenIdConnectApplicationSettingsClient.RequestObjectSigningAlg?
        public var responseTypes: [Okta.OpenIdConnectApplicationSettingsClient.ResponseTypes]?
        public var sectorIdentifierUri: String?
        public var subjectType: Okta.OpenIdConnectApplicationSettingsClient.SubjectType?
        public var tosUri: String?
        public var wildcardRedirect: Okta.OpenIdConnectApplicationSettingsClient.WildcardRedirect?

        public init(
            grantTypes: [Okta.OpenIdConnectApplicationSettingsClient.GrantTypes],
            applicationType: Okta.OpenIdConnectApplicationSettingsClient.ApplicationType? = nil,
            backchannelAuthenticationRequestSigningAlg: Okta.OpenIdConnectApplicationSettingsClient.BackchannelAuthenticationRequestSigningAlg? = nil,
            backchannelCustomAuthenticatorId: String? = nil,
            backchannelTokenDeliveryMode: Okta.OpenIdConnectApplicationSettingsClient.BackchannelTokenDeliveryMode? = nil,
            clientUri: String? = nil,
            consentMethod: Okta.OpenIdConnectApplicationSettingsClient.ConsentMethod? = nil,
            dpopBoundAccessTokens: Bool? = nil,
            frontchannelLogoutSessionRequired: Bool? = nil,
            frontchannelLogoutUri: String? = nil,
            idTokenEncryptedResponseAlg: Okta.OpenIdConnectApplicationSettingsClient.IdTokenEncryptedResponseAlg? = nil,
            idpInitiatedLogin: Okta.OpenIdConnectApplicationIdpInitiatedLogin? = nil,
            initiateLoginUri: String? = nil,
            issuerMode: Okta.OpenIdConnectApplicationSettingsClient.IssuerMode? = nil,
            jwks: Okta.OpenIdConnectApplicationSettingsClientKeys? = nil,
            jwksUri: String? = nil,
            logoUri: String? = nil,
            network: Okta.OpenIdConnectApplicationNetwork? = nil,
            participateSlo: Bool? = nil,
            policyUri: String? = nil,
            postLogoutRedirectUris: [String]? = nil,
            redirectUris: [String]? = nil,
            refreshToken: Okta.OpenIdConnectApplicationSettingsRefreshToken? = nil,
            requestObjectSigningAlg: Okta.OpenIdConnectApplicationSettingsClient.RequestObjectSigningAlg? = nil,
            responseTypes: [Okta.OpenIdConnectApplicationSettingsClient.ResponseTypes]? = nil,
            sectorIdentifierUri: String? = nil,
            subjectType: Okta.OpenIdConnectApplicationSettingsClient.SubjectType? = nil,
            tosUri: String? = nil,
            wildcardRedirect: Okta.OpenIdConnectApplicationSettingsClient.WildcardRedirect? = nil
        ) {
            self.grantTypes = grantTypes
            self.applicationType = applicationType
            self.backchannelAuthenticationRequestSigningAlg = backchannelAuthenticationRequestSigningAlg
            self.backchannelCustomAuthenticatorId = backchannelCustomAuthenticatorId
            self.backchannelTokenDeliveryMode = backchannelTokenDeliveryMode
            self.clientUri = clientUri
            self.consentMethod = consentMethod
            self.dpopBoundAccessTokens = dpopBoundAccessTokens
            self.frontchannelLogoutSessionRequired = frontchannelLogoutSessionRequired
            self.frontchannelLogoutUri = frontchannelLogoutUri
            self.idTokenEncryptedResponseAlg = idTokenEncryptedResponseAlg
            self.idpInitiatedLogin = idpInitiatedLogin
            self.initiateLoginUri = initiateLoginUri
            self.issuerMode = issuerMode
            self.jwks = jwks
            self.jwksUri = jwksUri
            self.logoUri = logoUri
            self.network = network
            self.participateSlo = participateSlo
            self.policyUri = policyUri
            self.postLogoutRedirectUris = postLogoutRedirectUris
            self.redirectUris = redirectUris
            self.refreshToken = refreshToken
            self.requestObjectSigningAlg = requestObjectSigningAlg
            self.responseTypes = responseTypes
            self.sectorIdentifierUri = sectorIdentifierUri
            self.subjectType = subjectType
            self.tosUri = tosUri
            self.wildcardRedirect = wildcardRedirect
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.ApplicationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browser": .browser
            case "native": .native
            case "service": .service
            case "web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browser: "browser"
        case .native: "native"
        case .service: "service"
        case .web: "web"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.BackchannelAuthenticationRequestSigningAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.BackchannelTokenDeliveryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "poll": .poll
            case "ping": .ping
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .poll: "poll"
        case .ping: "ping"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.ConsentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUIRED": .required
            case "TRUSTED": .trusted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "REQUIRED"
        case .trusted: "TRUSTED"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.GrantTypes {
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

extension Okta.OpenIdConnectApplicationSettingsClient.IdTokenEncryptedResponseAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA-OAEP-256": .rsaOaep256
            case "RSA-OAEP-384": .rsaOaep384
            case "RSA-OAEP-512": .rsaOaep512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaOaep256: "RSA-OAEP-256"
        case .rsaOaep384: "RSA-OAEP-384"
        case .rsaOaep512: "RSA-OAEP-512"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM_URL": .customUrl
            case "DYNAMIC": .dynamic
            case "ORG_URL": .orgUrl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customUrl: "CUSTOM_URL"
        case .dynamic: "DYNAMIC"
        case .orgUrl: "ORG_URL"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.RequestObjectSigningAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.ResponseTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "id_token": .idToken
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .idToken: "id_token"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "pairwise": .pairwise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .pairwise: "pairwise"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient.WildcardRedirect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "SUBDOMAIN": .subdomain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .subdomain: "SUBDOMAIN"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum ApplicationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browser
        case native
        case service
        case web
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum BackchannelAuthenticationRequestSigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
        case rs256
        case rs384
        case rs512
        case es256
        case es384
        case es512
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum BackchannelTokenDeliveryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case poll
        case ping
        case push
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum ConsentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case trusted
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum IdTokenEncryptedResponseAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaOaep256
        case rsaOaep384
        case rsaOaep512
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customUrl
        case dynamic
        case orgUrl
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum RequestObjectSigningAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
        case rs256
        case rs384
        case rs512
        case es256
        case es384
        case es512
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum ResponseTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case idToken
        case token
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case pairwise
        case other(String)
    }
}

extension Okta.OpenIdConnectApplicationSettingsClient {
    public enum WildcardRedirect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case subdomain
        case other(String)
    }
}
