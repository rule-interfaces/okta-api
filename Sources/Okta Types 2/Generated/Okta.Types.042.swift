public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorKeyTac: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var key: Okta.AuthenticatorKeyTac.Key?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Okta.AuthenticatorKeyTac.Status?
        public var type: Okta.AuthenticatorKeyTac.TypeValue?
        @Named("_links")
        public var links: Okta.AuthenticatorLinks?
        public var provider: Okta.AuthenticatorKeyTac.Provider?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            key: Okta.AuthenticatorKeyTac.Key? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Okta.AuthenticatorKeyTac.Status? = nil,
            type: Okta.AuthenticatorKeyTac.TypeValue? = nil,
            links: Okta.AuthenticatorLinks? = nil,
            provider: Okta.AuthenticatorKeyTac.Provider? = nil
        ) {
            self.created = created
            self.description = description
            self.id = id
            self.key = key
            self.lastUpdated = lastUpdated
            self.name = name
            self.status = status
            self.type = type
            self.links = links
            self.provider = provider
        }
    }
}

extension Okta.AuthenticatorKeyTac.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_app": .customApp
            case "duo": .duo
            case "external_idp": .externalIdp
            case "google_otp": .googleOtp
            case "okta_email": .oktaEmail
            case "okta_password": .oktaPassword
            case "okta_verify": .oktaVerify
            case "onprem_mfa": .onpremMfa
            case "phone_number": .phoneNumber
            case "security_key": .securityKey
            case "security_question": .securityQuestion
            case "smart_card_idp": .smartCardIdp
            case "symantec_vip": .symantecVip
            case "webauthn": .webauthn
            case "yubikey_token": .yubikeyToken
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customApp: "custom_app"
        case .duo: "duo"
        case .externalIdp: "external_idp"
        case .googleOtp: "google_otp"
        case .oktaEmail: "okta_email"
        case .oktaPassword: "okta_password"
        case .oktaVerify: "okta_verify"
        case .onpremMfa: "onprem_mfa"
        case .phoneNumber: "phone_number"
        case .securityKey: "security_key"
        case .securityQuestion: "security_question"
        case .smartCardIdp: "smart_card_idp"
        case .symantecVip: "symantec_vip"
        case .webauthn: "webauthn"
        case .yubikeyToken: "yubikey_token"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorKeyTac.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorKeyTac.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "email": .email
            case "federated": .federated
            case "password": .password
            case "phone": .phone
            case "security_key": .securityKey
            case "security_question": .securityQuestion
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .email: "email"
        case .federated: "federated"
        case .password: "password"
        case .phone: "phone"
        case .securityKey: "security_key"
        case .securityQuestion: "security_question"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorKeyTac.Provider.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complexity: Hashable, Sendable, JSON.Coded {
        public var numbers: Bool?
        public var letters: Bool?
        @Named("specialCharacters")
        public var specialCharacters: Bool?

        public init(numbers: Bool? = nil, letters: Bool? = nil, specialCharacters: Bool? = nil) {
            self.numbers = numbers
            self.letters = letters
            self.specialCharacters = specialCharacters
        }
    }
}

extension Okta.AuthenticatorKeyTac.Provider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        @Named("minTtl")
        public var minTtl: Double
        @Named("maxTtl")
        public var maxTtl: Double
        @Named("defaultTtl")
        public var defaultTtl: Double
        public var length: Double
        public var complexity: Okta.AuthenticatorKeyTac.Provider.Configuration.Complexity
        @Named("multiUseAllowed")
        public var multiUseAllowed: Bool?

        public init(minTtl: Double, maxTtl: Double, defaultTtl: Double, length: Double, complexity: Okta.AuthenticatorKeyTac.Provider.Configuration.Complexity, multiUseAllowed: Bool? = nil) {
            self.minTtl = minTtl
            self.maxTtl = maxTtl
            self.defaultTtl = defaultTtl
            self.length = length
            self.complexity = complexity
            self.multiUseAllowed = multiUseAllowed
        }
    }
}

extension Okta.AuthenticatorKeyTac {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customApp
        case duo
        case externalIdp
        case googleOtp
        case oktaEmail
        case oktaPassword
        case oktaVerify
        case onpremMfa
        case phoneNumber
        case securityKey
        case securityQuestion
        case smartCardIdp
        case symantecVip
        case webauthn
        case yubikeyToken
        case tac
        case other(String)
    }
}

extension Okta.AuthenticatorKeyTac {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorKeyTac {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case email
        case federated
        case password
        case phone
        case securityKey
        case securityQuestion
        case tac
        case other(String)
    }
}

extension Okta.AuthenticatorKeyTac {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var configuration: Okta.AuthenticatorKeyTac.Provider.Configuration?

        public init(type: String? = nil, configuration: Okta.AuthenticatorKeyTac.Provider.Configuration? = nil) {
            self.type = type
            self.configuration = configuration
        }
    }
}
