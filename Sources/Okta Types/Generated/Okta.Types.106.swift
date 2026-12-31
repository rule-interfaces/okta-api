import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorSupported: Hashable, Sendable, JSON.Coded {
        public var enrollment: Okta.UserFactorSupported.Enrollment?
        @Named("factorType")
        public var factorType: Okta.UserFactorSupported.FactorType?
        public var provider: Okta.UserFactorSupported.Provider?
        public var status: Okta.UserFactorSupported.Status?
        @Named("vendorName")
        public var vendorName: String?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.UserFactorLinks?

        @inline(never)
        public init(
            enrollment: Okta.UserFactorSupported.Enrollment? = nil,
            factorType: Okta.UserFactorSupported.FactorType? = nil,
            provider: Okta.UserFactorSupported.Provider? = nil,
            status: Okta.UserFactorSupported.Status? = nil,
            vendorName: String? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.UserFactorLinks? = nil
        ) {
            self.enrollment = enrollment
            self.factorType = factorType
            self.provider = provider
            self.status = status
            self.vendorName = vendorName
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.UserFactorSupported.Enrollment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorSupported.FactorType {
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

extension Okta.UserFactorSupported.Provider {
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

extension Okta.UserFactorSupported.Status {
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

extension Okta.UserFactorSupported {
    public enum Enrollment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}

extension Okta.UserFactorSupported {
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

extension Okta.UserFactorSupported {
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

extension Okta.UserFactorSupported {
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
