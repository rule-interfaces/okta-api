import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeConstraint: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethods")
        public var authenticationMethods: [Okta.AuthenticationMethodObject]?
        @Named("excludedAuthenticationMethods")
        public var excludedAuthenticationMethods: JSON?
        public var methods: [Okta.KnowledgeConstraint.Methods]?
        @Named("reauthenticateIn")
        public var reauthenticateIn: String?
        public var required: Bool?
        public var types: [Okta.KnowledgeConstraint.Types]?

        public init(
            authenticationMethods: [Okta.AuthenticationMethodObject]? = nil,
            excludedAuthenticationMethods: JSON? = nil,
            methods: [Okta.KnowledgeConstraint.Methods]? = nil,
            reauthenticateIn: String? = nil,
            required: Bool? = nil,
            types: [Okta.KnowledgeConstraint.Types]? = nil
        ) {
            self.authenticationMethods = authenticationMethods
            self.excludedAuthenticationMethods = excludedAuthenticationMethods
            self.methods = methods
            self.reauthenticateIn = reauthenticateIn
            self.required = required
            self.types = types
        }
    }
}

extension Okta.KnowledgeConstraint.Methods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASSWORD": .password
            case "SECURITY_QUESTION": .securityQuestion
            case "SMS": .sms
            case "VOICE": .voice
            case "EMAIL": .email
            case "PUSH": .push
            case "SIGNED_NONCE": .signedNonce
            case "OTP": .otp
            case "TOTP": .totp
            case "WEBAUTHN": .webauthn
            case "DUO": .duo
            case "IDP": .idp
            case "CERT": .cert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "PASSWORD"
        case .securityQuestion: "SECURITY_QUESTION"
        case .sms: "SMS"
        case .voice: "VOICE"
        case .email: "EMAIL"
        case .push: "PUSH"
        case .signedNonce: "SIGNED_NONCE"
        case .otp: "OTP"
        case .totp: "TOTP"
        case .webauthn: "WEBAUTHN"
        case .duo: "DUO"
        case .idp: "IDP"
        case .cert: "CERT"
        case .other(let value): value
        }
    }
}

extension Okta.KnowledgeConstraint.Types {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECURITY_KEY": .securityKey
            case "PHONE": .phone
            case "EMAIL": .email
            case "PASSWORD": .password
            case "SECURITY_QUESTION": .securityQuestion
            case "APP": .app
            case "FEDERATED": .federated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securityKey: "SECURITY_KEY"
        case .phone: "PHONE"
        case .email: "EMAIL"
        case .password: "PASSWORD"
        case .securityQuestion: "SECURITY_QUESTION"
        case .app: "APP"
        case .federated: "FEDERATED"
        case .other(let value): value
        }
    }
}

extension Okta.KnowledgeConstraint {
    public enum Methods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case securityQuestion
        case sms
        case voice
        case email
        case push
        case signedNonce
        case otp
        case totp
        case webauthn
        case duo
        case idp
        case cert
        case other(String)
    }
}

extension Okta.KnowledgeConstraint {
    public enum Types: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securityKey
        case phone
        case email
        case password
        case securityQuestion
        case app
        case federated
        case other(String)
    }
}
