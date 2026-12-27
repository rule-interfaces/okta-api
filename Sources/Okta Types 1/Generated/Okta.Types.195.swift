import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogAuthenticationContext: Hashable, Sendable, JSON.Coded {
        @Named("authenticationProvider")
        public var authenticationProvider: Okta.LogAuthenticationContext.AuthenticationProvider?
        @Named("authenticationStep")
        public var authenticationStep: Int64?
        @Named("credentialProvider")
        public var credentialProvider: Okta.LogAuthenticationContext.CredentialProvider?
        @Named("credentialType")
        public var credentialType: Okta.LogAuthenticationContext.CredentialType?
        @Named("externalSessionId")
        public var externalSessionId: String?
        public var interface: String?
        public var issuer: Okta.LogIssuer?

        public init(
            authenticationProvider: Okta.LogAuthenticationContext.AuthenticationProvider? = nil,
            authenticationStep: Int64? = nil,
            credentialProvider: Okta.LogAuthenticationContext.CredentialProvider? = nil,
            credentialType: Okta.LogAuthenticationContext.CredentialType? = nil,
            externalSessionId: String? = nil,
            interface: String? = nil,
            issuer: Okta.LogIssuer? = nil
        ) {
            self.authenticationProvider = authenticationProvider
            self.authenticationStep = authenticationStep
            self.credentialProvider = credentialProvider
            self.credentialType = credentialType
            self.externalSessionId = externalSessionId
            self.interface = interface
            self.issuer = issuer
        }
    }
}

extension Okta.LogAuthenticationContext.AuthenticationProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE_DIRECTORY": .activeDirectory
            case "FACTOR_PROVIDER": .factorProvider
            case "FEDERATION": .federation
            case "LDAP": .ldap
            case "OKTA_AUTHENTICATION_PROVIDER": .oktaAuthenticationProvider
            case "SOCIAL": .social
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activeDirectory: "ACTIVE_DIRECTORY"
        case .factorProvider: "FACTOR_PROVIDER"
        case .federation: "FEDERATION"
        case .ldap: "LDAP"
        case .oktaAuthenticationProvider: "OKTA_AUTHENTICATION_PROVIDER"
        case .social: "SOCIAL"
        case .other(let value): value
        }
    }
}

extension Okta.LogAuthenticationContext.CredentialProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DUO": .duo
            case "GOOGLE": .google
            case "OKTA_AUTHENTICATION_PROVIDER": .oktaAuthenticationProvider
            case "OKTA_CREDENTIAL_PROVIDER": .oktaCredentialProvider
            case "RSA": .rsa
            case "SYMANTEC": .symantec
            case "YUBIKEY": .yubikey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duo: "DUO"
        case .google: "GOOGLE"
        case .oktaAuthenticationProvider: "OKTA_AUTHENTICATION_PROVIDER"
        case .oktaCredentialProvider: "OKTA_CREDENTIAL_PROVIDER"
        case .rsa: "RSA"
        case .symantec: "SYMANTEC"
        case .yubikey: "YUBIKEY"
        case .other(let value): value
        }
    }
}

extension Okta.LogAuthenticationContext.CredentialType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSERTION": .assertion
            case "CERTIFICATE": .certificate
            case "DEVICE_UDID": .deviceUdid
            case "EMAIL": .email
            case "IWA": .iwa
            case "JWT": .jwt
            case "OAuth 2.0": .oAuth20
            case "OKTA_CLIENT_SESSION": .oktaClientSession
            case "OTP": .otp
            case "PASSWORD": .password
            case "PRE_SHARED_SYMMETRIC_KEY": .preSharedSymmetricKey
            case "SMS": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assertion: "ASSERTION"
        case .certificate: "CERTIFICATE"
        case .deviceUdid: "DEVICE_UDID"
        case .email: "EMAIL"
        case .iwa: "IWA"
        case .jwt: "JWT"
        case .oAuth20: "OAuth 2.0"
        case .oktaClientSession: "OKTA_CLIENT_SESSION"
        case .otp: "OTP"
        case .password: "PASSWORD"
        case .preSharedSymmetricKey: "PRE_SHARED_SYMMETRIC_KEY"
        case .sms: "SMS"
        case .other(let value): value
        }
    }
}

extension Okta.LogAuthenticationContext {
    public enum AuthenticationProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activeDirectory
        case factorProvider
        case federation
        case ldap
        case oktaAuthenticationProvider
        case social
        case other(String)
    }
}

extension Okta.LogAuthenticationContext {
    public enum CredentialProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duo
        case google
        case oktaAuthenticationProvider
        case oktaCredentialProvider
        case rsa
        case symantec
        case yubikey
        case other(String)
    }
}

extension Okta.LogAuthenticationContext {
    public enum CredentialType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assertion
        case certificate
        case deviceUdid
        case email
        case iwa
        case jwt
        case oAuth20
        case oktaClientSession
        case otp
        case password
        case preSharedSymmetricKey
        case sms
        case other(String)
    }
}
