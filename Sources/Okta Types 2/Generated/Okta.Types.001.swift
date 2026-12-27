public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WellKnownAppAuthenticatorConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("appAuthenticatorEnrollEndpoint")
        public var appAuthenticatorEnrollEndpoint: String?
        @Named("authenticatorId")
        public var authenticatorId: String?
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var key: Okta.WellKnownAppAuthenticatorConfiguration.Key?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("orgId")
        public var orgId: String?
        public var settings: Okta.WellKnownAppAuthenticatorConfiguration.Settings?
        @Named("supportedMethods")
        public var supportedMethods: [Okta.SupportedMethods]?
        public var type: String?

        public init(
            appAuthenticatorEnrollEndpoint: String? = nil,
            authenticatorId: String? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            key: Okta.WellKnownAppAuthenticatorConfiguration.Key? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            orgId: String? = nil,
            settings: Okta.WellKnownAppAuthenticatorConfiguration.Settings? = nil,
            supportedMethods: [Okta.SupportedMethods]? = nil,
            type: String? = nil
        ) {
            self.appAuthenticatorEnrollEndpoint = appAuthenticatorEnrollEndpoint
            self.authenticatorId = authenticatorId
            self.createdDate = createdDate
            self.key = key
            self.lastUpdated = lastUpdated
            self.name = name
            self.orgId = orgId
            self.settings = settings
            self.supportedMethods = supportedMethods
            self.type = type
        }
    }
}

extension Okta.WellKnownAppAuthenticatorConfiguration.Key {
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

extension Okta.WellKnownAppAuthenticatorConfiguration.Settings.UserVerification {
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

extension Okta.WellKnownAppAuthenticatorConfiguration.Settings {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferred
        case required
        case other(String)
    }
}

extension Okta.WellKnownAppAuthenticatorConfiguration {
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

extension Okta.WellKnownAppAuthenticatorConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("userVerification")
        public var userVerification: Okta.WellKnownAppAuthenticatorConfiguration.Settings.UserVerification?

        public init(userVerification: Okta.WellKnownAppAuthenticatorConfiguration.Settings.UserVerification? = nil) {
            self.userVerification = userVerification
        }
    }
}
