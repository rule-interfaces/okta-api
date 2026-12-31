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
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var amr: [Okta.Session.Amr]?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var idp: Okta.SessionIdentityProvider?
        @Named("lastFactorVerification")
        public var lastFactorVerification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastPasswordVerification")
        public var lastPasswordVerification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var login: String?
        public var status: Okta.Session.Status?
        @Named("userId")
        public var userId: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            amr: [Okta.Session.Amr]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            idp: Okta.SessionIdentityProvider? = nil,
            lastFactorVerification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastPasswordVerification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            login: String? = nil,
            status: Okta.Session.Status? = nil,
            userId: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.amr = amr
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.idp = idp
            self.lastFactorVerification = lastFactorVerification
            self.lastPasswordVerification = lastPasswordVerification
            self.login = login
            self.status = status
            self.userId = userId
            self.links = links
        }
    }
}

extension Okta.Session.Amr {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fpt": .fpt
            case "geo": .geo
            case "hwk": .hwk
            case "kba": .kba
            case "mca": .mca
            case "mfa": .mfa
            case "otp": .otp
            case "pwd": .pwd
            case "sc": .sc
            case "sms": .sms
            case "swk": .swk
            case "tel": .tel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fpt: "fpt"
        case .geo: "geo"
        case .hwk: "hwk"
        case .kba: "kba"
        case .mca: "mca"
        case .mfa: "mfa"
        case .otp: "otp"
        case .pwd: "pwd"
        case .sc: "sc"
        case .sms: "sms"
        case .swk: "swk"
        case .tel: "tel"
        case .other(let value): value
        }
    }
}

extension Okta.Session.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "MFA_ENROLL": .mfaEnroll
            case "MFA_REQUIRED": .mfaRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .mfaEnroll: "MFA_ENROLL"
        case .mfaRequired: "MFA_REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.Session {
    public enum Amr: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fpt
        case geo
        case hwk
        case kba
        case mca
        case mfa
        case otp
        case pwd
        case sc
        case sms
        case swk
        case tel
        case other(String)
    }
}

extension Okta.Session {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case mfaEnroll
        case mfaRequired
        case other(String)
    }
}
