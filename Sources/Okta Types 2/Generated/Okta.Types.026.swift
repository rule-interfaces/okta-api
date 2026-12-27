public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorKeyCustomApp: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var key: Okta.AuthenticatorKeyCustomApp.Key?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Okta.AuthenticatorKeyCustomApp.Status?
        public var type: Okta.AuthenticatorKeyCustomApp.TypeValue?
        @Named("_links")
        public var links: Okta.AuthenticatorLinks?
        @Named("agreeToTerms")
        public var agreeToTerms: Bool?
        public var provider: Okta.AuthenticatorKeyCustomApp.Provider?
        public var settings: Okta.AuthenticatorKeyCustomApp.Settings?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            key: Okta.AuthenticatorKeyCustomApp.Key? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Okta.AuthenticatorKeyCustomApp.Status? = nil,
            type: Okta.AuthenticatorKeyCustomApp.TypeValue? = nil,
            links: Okta.AuthenticatorLinks? = nil,
            agreeToTerms: Bool? = nil,
            provider: Okta.AuthenticatorKeyCustomApp.Provider? = nil,
            settings: Okta.AuthenticatorKeyCustomApp.Settings? = nil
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
            self.agreeToTerms = agreeToTerms
            self.provider = provider
            self.settings = settings
        }
    }
}

extension Okta.AuthenticatorKeyCustomApp.Key {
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

extension Okta.AuthenticatorKeyCustomApp.Status {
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

extension Okta.AuthenticatorKeyCustomApp.TypeValue {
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

extension Okta.AuthenticatorKeyCustomApp.Provider.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Apns: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("appBundleId")
        public var appBundleId: String?
        @Named("debugAppBundleId")
        public var debugAppBundleId: String?

        public init(id: String? = nil, appBundleId: String? = nil, debugAppBundleId: String? = nil) {
            self.id = id
            self.appBundleId = appBundleId
            self.debugAppBundleId = debugAppBundleId
        }
    }
}

extension Okta.AuthenticatorKeyCustomApp.Provider.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fcm: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Okta.AuthenticatorKeyCustomApp.Provider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var apns: Okta.AuthenticatorKeyCustomApp.Provider.Configuration.Apns?
        public var fcm: Okta.AuthenticatorKeyCustomApp.Provider.Configuration.Fcm?

        public init(apns: Okta.AuthenticatorKeyCustomApp.Provider.Configuration.Apns? = nil, fcm: Okta.AuthenticatorKeyCustomApp.Provider.Configuration.Fcm? = nil) {
            self.apns = apns
            self.fcm = fcm
        }
    }
}

extension Okta.AuthenticatorKeyCustomApp.Settings.UserVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREFERRED": .preferred
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferred: "PREFERRED"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorKeyCustomApp.Settings {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferred
        case required
        case other(String)
    }
}

extension Okta.AuthenticatorKeyCustomApp {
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

extension Okta.AuthenticatorKeyCustomApp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorKeyCustomApp {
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

extension Okta.AuthenticatorKeyCustomApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var configuration: Okta.AuthenticatorKeyCustomApp.Provider.Configuration?

        public init(type: String? = nil, configuration: Okta.AuthenticatorKeyCustomApp.Provider.Configuration? = nil) {
            self.type = type
            self.configuration = configuration
        }
    }
}

extension Okta.AuthenticatorKeyCustomApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("userVerification")
        public var userVerification: Okta.AuthenticatorKeyCustomApp.Settings.UserVerification?
        @Named("appInstanceId")
        public var appInstanceId: String?

        public init(userVerification: Okta.AuthenticatorKeyCustomApp.Settings.UserVerification? = nil, appInstanceId: String? = nil) {
            self.userVerification = userVerification
            self.appInstanceId = appInstanceId
        }
    }
}
