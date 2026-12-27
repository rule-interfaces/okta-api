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
    public struct TacAuthenticatorEnrollment: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var key: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var nickname: String?
        public var profile: Okta.AuthenticatorProfileTacResponsePost?
        public var status: String?
        public var type: Okta.TacAuthenticatorEnrollment.TypeValue?
        @Named("_links")
        public var links: Okta.AuthenticatorEnrollmentLinks?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            key: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            nickname: String? = nil,
            profile: Okta.AuthenticatorProfileTacResponsePost? = nil,
            status: String? = nil,
            type: Okta.TacAuthenticatorEnrollment.TypeValue? = nil,
            links: Okta.AuthenticatorEnrollmentLinks? = nil
        ) {
            self.created = created
            self.id = id
            self.key = key
            self.lastUpdated = lastUpdated
            self.name = name
            self.nickname = nickname
            self.profile = profile
            self.status = status
            self.type = type
            self.links = links
        }
    }
}

extension Okta.TacAuthenticatorEnrollment.TypeValue {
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

extension Okta.TacAuthenticatorEnrollment {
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
