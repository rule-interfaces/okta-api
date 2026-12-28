import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorEnrollmentPolicyAuthenticatorSettings: Hashable, Sendable, JSON.Coded {
        public var constraints: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Constraints?
        public var enroll: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Enroll?
        public var id: String?
        public var key: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Key?

        public init(
            constraints: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Constraints? = nil,
            enroll: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Enroll? = nil,
            id: String? = nil,
            key: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Key? = nil
        ) {
            self.constraints = constraints
            self.enroll = enroll
            self.id = id
            self.key = key
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Enroll.SelfValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_ALLOWED": .notAllowed
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notAllowed: "NOT_ALLOWED"
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Enroll {
    public enum SelfValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notAllowed
        case optional
        case required
        case other(String)
    }
}

extension Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_app": .customApp
            case "custom_otp": .customOtp
            case "duo": .duo
            case "external_idp": .externalIdp
            case "google_otp": .googleOtp
            case "okta_email": .oktaEmail
            case "okta_password": .oktaPassword
            case "okta_verify": .oktaVerify
            case "onprem_mfa": .onpremMfa
            case "phone_number": .phoneNumber
            case "rsa_token": .rsaToken
            case "security_question": .securityQuestion
            case "symantec_vip": .symantecVip
            case "webauthn": .webauthn
            case "yubikey_token": .yubikeyToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customApp: "custom_app"
        case .customOtp: "custom_otp"
        case .duo: "duo"
        case .externalIdp: "external_idp"
        case .googleOtp: "google_otp"
        case .oktaEmail: "okta_email"
        case .oktaPassword: "okta_password"
        case .oktaVerify: "okta_verify"
        case .onpremMfa: "onprem_mfa"
        case .phoneNumber: "phone_number"
        case .rsaToken: "rsa_token"
        case .securityQuestion: "security_question"
        case .symantecVip: "symantec_vip"
        case .webauthn: "webauthn"
        case .yubikeyToken: "yubikey_token"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Constraints: Hashable, Sendable, JSON.Coded {
        @Named("aaguidGroups")
        public var aaguidGroups: [String]?

        public init(aaguidGroups: [String]? = nil) {
            self.aaguidGroups = aaguidGroups
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enroll: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Enroll.SelfValue?
        @Named("autoEnroll")
        public var autoEnroll: Bool?
        @Named("gracePeriod")
        public var gracePeriod: Okta.EnrollmentPolicyAuthenticatorGracePeriod?

        public init(
            self _self: Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings.Enroll.SelfValue? = nil,
            autoEnroll: Bool? = nil,
            gracePeriod: Okta.EnrollmentPolicyAuthenticatorGracePeriod? = nil
        ) {
            self.`self` = _self
            self.autoEnroll = autoEnroll
            self.gracePeriod = gracePeriod
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicyAuthenticatorSettings {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customApp
        case customOtp
        case duo
        case externalIdp
        case googleOtp
        case oktaEmail
        case oktaPassword
        case oktaVerify
        case onpremMfa
        case phoneNumber
        case rsaToken
        case securityQuestion
        case symantecVip
        case webauthn
        case yubikeyToken
        case other(String)
    }
}
