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
    public struct UserFactorToken: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("factorType")
        public var factorType: Okta.UserFactorToken.FactorType?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.UserFactorTokenProfile?
        public var provider: Okta.UserFactorToken.Provider?
        public var status: Okta.UserFactorToken.Status?
        @Named("vendorName")
        public var vendorName: String?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.UserFactorLinks?
        public var verify: Okta.UserFactorToken.Verify?

        @inline(never)
        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            factorType: Okta.UserFactorToken.FactorType? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.UserFactorTokenProfile? = nil,
            provider: Okta.UserFactorToken.Provider? = nil,
            status: Okta.UserFactorToken.Status? = nil,
            vendorName: String? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.UserFactorLinks? = nil,
            verify: Okta.UserFactorToken.Verify? = nil
        ) {
            self.created = created
            self.factorType = factorType
            self.id = id
            self.lastUpdated = lastUpdated
            self.profile = profile
            self.provider = provider
            self.status = status
            self.vendorName = vendorName
            self.embedded = embedded
            self.links = links
            self.verify = verify
        }
    }
}

extension Okta.UserFactorToken.FactorType {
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

extension Okta.UserFactorToken.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA": .rsa
            case "SYMANTEC": .symantec
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa: "RSA"
        case .symantec: "SYMANTEC"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorToken.Status {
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

extension Okta.UserFactorToken.Verify {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .userFactorTokenVerifyRsa(try Okta.UserFactorTokenVerifyRSA.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .userFactorTokenVerifySymantec(try Okta.UserFactorTokenVerifySymantec.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userFactorTokenVerifyRsa(let value): try Okta.UserFactorTokenVerifyRSA.coder.json(value)
                case .userFactorTokenVerifySymantec(let value): try Okta.UserFactorTokenVerifySymantec.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.UserFactorToken {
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

extension Okta.UserFactorToken {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa
        case symantec
        case other(String)
    }
}

extension Okta.UserFactorToken {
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

extension Okta.UserFactorToken {
    public enum Verify: Hashable, Sendable, JSON.Coded {
        indirect case userFactorTokenVerifyRsa(Okta.UserFactorTokenVerifyRSA)
        indirect case userFactorTokenVerifySymantec(Okta.UserFactorTokenVerifySymantec)
        case other(JSON)
    }
}
