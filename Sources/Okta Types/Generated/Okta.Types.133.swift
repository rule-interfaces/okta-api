public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnPreregistrationFactor: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("factorType")
        public var factorType: Okta.WebAuthnPreregistrationFactor.FactorType?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: JSON?
        public var provider: Okta.WebAuthnPreregistrationFactor.Provider?
        public var status: Okta.WebAuthnPreregistrationFactor.Status?
        @Named("vendorName")
        public var vendorName: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            factorType: Okta.WebAuthnPreregistrationFactor.FactorType? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: JSON? = nil,
            provider: Okta.WebAuthnPreregistrationFactor.Provider? = nil,
            status: Okta.WebAuthnPreregistrationFactor.Status? = nil,
            vendorName: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.created = created
            self.factorType = factorType
            self.id = id
            self.lastUpdated = lastUpdated
            self.profile = profile
            self.provider = provider
            self.status = status
            self.vendorName = vendorName
            self.links = links
        }
    }
}

extension Okta.WebAuthnPreregistrationFactor.FactorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "call": .call
            case "email": .email
            case "push": .push
            case "question": .question
            case "signed_nonce": .signedNonce
            case "sms": .sms
            case "token": .token
            case "token:hardware": .tokenHardware
            case "token:hotp": .tokenHotp
            case "token:software:totp": .tokenSoftwareTotp
            case "u2f": .u2f
            case "web": .web
            case "webauthn": .webauthn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .call: "call"
        case .email: "email"
        case .push: "push"
        case .question: "question"
        case .signedNonce: "signed_nonce"
        case .sms: "sms"
        case .token: "token"
        case .tokenHardware: "token:hardware"
        case .tokenHotp: "token:hotp"
        case .tokenSoftwareTotp: "token:software:totp"
        case .u2f: "u2f"
        case .web: "web"
        case .webauthn: "webauthn"
        case .other(let value): value
        }
    }
}

extension Okta.WebAuthnPreregistrationFactor.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "DUO": .duo
            case "FIDO": .fido
            case "GOOGLE": .google
            case "OKTA": .okta
            case "RSA": .rsa
            case "SYMANTEC": .symantec
            case "YUBICO": .yubico
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .duo: "DUO"
        case .fido: "FIDO"
        case .google: "GOOGLE"
        case .okta: "OKTA"
        case .rsa: "RSA"
        case .symantec: "SYMANTEC"
        case .yubico: "YUBICO"
        case .other(let value): value
        }
    }
}

extension Okta.WebAuthnPreregistrationFactor.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DISABLED": .disabled
            case "ENROLLED": .enrolled
            case "EXPIRED": .expired
            case "INACTIVE": .inactive
            case "NOT_SETUP": .notSetup
            case "PENDING_ACTIVATION": .pendingActivation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .disabled: "DISABLED"
        case .enrolled: "ENROLLED"
        case .expired: "EXPIRED"
        case .inactive: "INACTIVE"
        case .notSetup: "NOT_SETUP"
        case .pendingActivation: "PENDING_ACTIVATION"
        case .other(let value): value
        }
    }
}

extension Okta.WebAuthnPreregistrationFactor {
    public enum FactorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case call
        case email
        case push
        case question
        case signedNonce
        case sms
        case token
        case tokenHardware
        case tokenHotp
        case tokenSoftwareTotp
        case u2f
        case web
        case webauthn
        case other(String)
    }
}

extension Okta.WebAuthnPreregistrationFactor {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case duo
        case fido
        case google
        case okta
        case rsa
        case symantec
        case yubico
        case other(String)
    }
}

extension Okta.WebAuthnPreregistrationFactor {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case enrolled
        case expired
        case inactive
        case notSetup
        case pendingActivation
        case other(String)
    }
}
