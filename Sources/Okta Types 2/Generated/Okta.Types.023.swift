import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatorMethodWebAuthn: Hashable, Sendable, JSON.Coded {
        public var status: Okta.AuthenticatorMethodWebAuthn.Status?
        public var type: Okta.AuthenticatorMethodWebAuthn.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?
        public var settings: Okta.AuthenticatorMethodWebAuthn.Settings?

        public init(
            status: Okta.AuthenticatorMethodWebAuthn.Status? = nil,
            type: Okta.AuthenticatorMethodWebAuthn.TypeValue? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil,
            settings: Okta.AuthenticatorMethodWebAuthn.Settings? = nil
        ) {
            self.status = status
            self.type = type
            self.links = links
            self.settings = settings
        }
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Status {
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

extension Okta.AuthenticatorMethodWebAuthn.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cert": .cert
            case "duo": .duo
            case "email": .email
            case "idp": .idp
            case "otp": .otp
            case "password": .password
            case "push": .push
            case "security_question": .securityQuestion
            case "signed_nonce": .signedNonce
            case "sms": .sms
            case "totp": .totp
            case "voice": .voice
            case "webauthn": .webauthn
            case "tac": .tac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cert: "cert"
        case .duo: "duo"
        case .email: "email"
        case .idp: "idp"
        case .otp: "otp"
        case .password: "password"
        case .push: "push"
        case .securityQuestion: "security_question"
        case .signedNonce: "signed_nonce"
        case .sms: "sms"
        case .totp: "totp"
        case .voice: "voice"
        case .webauthn: "webauthn"
        case .tac: "tac"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings.UserVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISCOURAGED": .discouraged
            case "PREFERRED": .preferred
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discouraged: "DISCOURAGED"
        case .preferred: "PREFERRED"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings.UserVerificationForVerify {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISCOURAGED": .discouraged
            case "PREFERRED": .preferred
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discouraged: "DISCOURAGED"
        case .preferred: "PREFERRED"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings.Attachment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY": .any
            case "BUILT_IN": .builtIn
            case "ROAMING": .roaming
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "ANY"
        case .builtIn: "BUILT_IN"
        case .roaming: "ROAMING"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings.ResidentKeyRequirement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISCOURAGED": .discouraged
            case "PREFERRED": .preferred
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discouraged: "DISCOURAGED"
        case .preferred: "PREFERRED"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings {
    public enum UserVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discouraged
        case preferred
        case required
        case other(String)
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings {
    public enum UserVerificationForVerify: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discouraged
        case preferred
        case required
        case other(String)
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings {
    public enum Attachment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case builtIn
        case roaming
        case other(String)
    }
}

extension Okta.AuthenticatorMethodWebAuthn.Settings {
    public enum ResidentKeyRequirement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discouraged
        case preferred
        case required
        case other(String)
    }
}

extension Okta.AuthenticatorMethodWebAuthn {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorMethodWebAuthn {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cert
        case duo
        case email
        case idp
        case otp
        case password
        case push
        case securityQuestion
        case signedNonce
        case sms
        case totp
        case voice
        case webauthn
        case tac
        case other(String)
    }
}

extension Okta.AuthenticatorMethodWebAuthn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("aaguidGroups")
        public var aaguidGroups: [Okta.AAGUIDGroupObject]?
        @Named("userVerification")
        public var userVerification: Okta.AuthenticatorMethodWebAuthn.Settings.UserVerification?
        @Named("userVerificationForVerify")
        public var userVerificationForVerify: Okta.AuthenticatorMethodWebAuthn.Settings.UserVerificationForVerify?
        public var attachment: Okta.AuthenticatorMethodWebAuthn.Settings.Attachment?
        @Named("rpId")
        public var rpId: Okta.WebAuthnRpId?
        @Named("enableAutofillUI")
        public var enableAutofillUi: Bool?
        @Named("residentKeyRequirement")
        public var residentKeyRequirement: Okta.AuthenticatorMethodWebAuthn.Settings.ResidentKeyRequirement?
        @Named("showSignInWithAPasskeyButton")
        public var showSignInWithAPasskeyButton: Bool?
        @Named("certBasedAttestationValidation")
        public var certBasedAttestationValidation: Bool?
        @Named("hardwareProtected")
        public var hardwareProtected: Bool?
        @Named("fipsCompliant")
        public var fipsCompliant: Bool?
        @Named("allowSyncablePasskeys")
        public var allowSyncablePasskeys: Bool?

        public init(
            aaguidGroups: [Okta.AAGUIDGroupObject]? = nil,
            userVerification: Okta.AuthenticatorMethodWebAuthn.Settings.UserVerification? = nil,
            userVerificationForVerify: Okta.AuthenticatorMethodWebAuthn.Settings.UserVerificationForVerify? = nil,
            attachment: Okta.AuthenticatorMethodWebAuthn.Settings.Attachment? = nil,
            rpId: Okta.WebAuthnRpId? = nil,
            enableAutofillUi: Bool? = nil,
            residentKeyRequirement: Okta.AuthenticatorMethodWebAuthn.Settings.ResidentKeyRequirement? = nil,
            showSignInWithAPasskeyButton: Bool? = nil,
            certBasedAttestationValidation: Bool? = nil,
            hardwareProtected: Bool? = nil,
            fipsCompliant: Bool? = nil,
            allowSyncablePasskeys: Bool? = nil
        ) {
            self.aaguidGroups = aaguidGroups
            self.userVerification = userVerification
            self.userVerificationForVerify = userVerificationForVerify
            self.attachment = attachment
            self.rpId = rpId
            self.enableAutofillUi = enableAutofillUi
            self.residentKeyRequirement = residentKeyRequirement
            self.showSignInWithAPasskeyButton = showSignInWithAPasskeyButton
            self.certBasedAttestationValidation = certBasedAttestationValidation
            self.hardwareProtected = hardwareProtected
            self.fipsCompliant = fipsCompliant
            self.allowSyncablePasskeys = allowSyncablePasskeys
        }
    }
}
