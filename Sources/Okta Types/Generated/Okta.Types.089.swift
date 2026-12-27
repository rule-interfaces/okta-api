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
    public struct AuthenticatorEnrollmentPolicy: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Okta.AuthenticatorEnrollmentPolicy.TypeValue
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Int64?
        public var status: Okta.AuthenticatorEnrollmentPolicy.Status?
        public var system: Bool?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.PolicyLinks?
        public var conditions: Okta.AuthenticatorEnrollmentPolicyConditions?
        public var settings: Okta.AuthenticatorEnrollmentPolicySettings?

        public init(
            name: String,
            type: Okta.AuthenticatorEnrollmentPolicy.TypeValue,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Int64? = nil,
            status: Okta.AuthenticatorEnrollmentPolicy.Status? = nil,
            system: Bool? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.PolicyLinks? = nil,
            conditions: Okta.AuthenticatorEnrollmentPolicyConditions? = nil,
            settings: Okta.AuthenticatorEnrollmentPolicySettings? = nil
        ) {
            self.name = name
            self.type = type
            self.created = created
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.priority = priority
            self.status = status
            self.system = system
            self.embedded = embedded
            self.links = links
            self.conditions = conditions
            self.settings = settings
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicy.Status {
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

extension Okta.AuthenticatorEnrollmentPolicy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_POLICY": .accessPolicy
            case "ENTITY_RISK": .entityRisk
            case "IDP_DISCOVERY": .idpDiscovery
            case "MFA_ENROLL": .mfaEnroll
            case "OKTA_SIGN_ON": .oktaSignOn
            case "PASSWORD": .password
            case "POST_AUTH_SESSION": .postAuthSession
            case "PROFILE_ENROLLMENT": .profileEnrollment
            case "DEVICE_SIGNAL_COLLECTION": .deviceSignalCollection
            case "SESSION_VIOLATION_DETECTION": .sessionViolationDetection
            case "CLIENT_UPDATE": .clientUpdate
            case "IDENTITY_CLAIM_SOURCING": .identityClaimSourcing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessPolicy: "ACCESS_POLICY"
        case .entityRisk: "ENTITY_RISK"
        case .idpDiscovery: "IDP_DISCOVERY"
        case .mfaEnroll: "MFA_ENROLL"
        case .oktaSignOn: "OKTA_SIGN_ON"
        case .password: "PASSWORD"
        case .postAuthSession: "POST_AUTH_SESSION"
        case .profileEnrollment: "PROFILE_ENROLLMENT"
        case .deviceSignalCollection: "DEVICE_SIGNAL_COLLECTION"
        case .sessionViolationDetection: "SESSION_VIOLATION_DETECTION"
        case .clientUpdate: "CLIENT_UPDATE"
        case .identityClaimSourcing: "IDENTITY_CLAIM_SOURCING"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticatorEnrollmentPolicy {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.AuthenticatorEnrollmentPolicy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessPolicy
        case entityRisk
        case idpDiscovery
        case mfaEnroll
        case oktaSignOn
        case password
        case postAuthSession
        case profileEnrollment
        case deviceSignalCollection
        case sessionViolationDetection
        case clientUpdate
        case identityClaimSourcing
        case other(String)
    }
}
