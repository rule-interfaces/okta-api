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
    public struct SessionViolationDetectionPolicyRule: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var priority: Int64?
        public var status: Okta.SessionViolationDetectionPolicyRule.Status?
        public var system: Bool?
        public var type: Okta.SessionViolationDetectionPolicyRule.TypeValue?
        @Named("_links")
        public var links: Okta.PolicyLinks?
        public var actions: Okta.SessionViolationDetectionPolicyRule.Actions?
        public var conditions: Okta.SessionViolationDetectionPolicyRule.Conditions?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            priority: Int64? = nil,
            status: Okta.SessionViolationDetectionPolicyRule.Status? = nil,
            system: Bool? = nil,
            type: Okta.SessionViolationDetectionPolicyRule.TypeValue? = nil,
            links: Okta.PolicyLinks? = nil,
            actions: Okta.SessionViolationDetectionPolicyRule.Actions? = nil,
            conditions: Okta.SessionViolationDetectionPolicyRule.Conditions? = nil
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.priority = priority
            self.status = status
            self.system = system
            self.type = type
            self.links = links
            self.actions = actions
            self.conditions = conditions
        }
    }
}

extension Okta.SessionViolationDetectionPolicyRule.Status {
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

extension Okta.SessionViolationDetectionPolicyRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCESS_POLICY": .accessPolicy
            case "DEVICE_SIGNAL_COLLECTION": .deviceSignalCollection
            case "ENTITY_RISK": .entityRisk
            case "IDP_DISCOVERY": .idpDiscovery
            case "MFA_ENROLL": .mfaEnroll
            case "PASSWORD": .password
            case "POST_AUTH_SESSION": .postAuthSession
            case "PROFILE_ENROLLMENT": .profileEnrollment
            case "SIGN_ON": .signOn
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
        case .deviceSignalCollection: "DEVICE_SIGNAL_COLLECTION"
        case .entityRisk: "ENTITY_RISK"
        case .idpDiscovery: "IDP_DISCOVERY"
        case .mfaEnroll: "MFA_ENROLL"
        case .password: "PASSWORD"
        case .postAuthSession: "POST_AUTH_SESSION"
        case .profileEnrollment: "PROFILE_ENROLLMENT"
        case .signOn: "SIGN_ON"
        case .sessionViolationDetection: "SESSION_VIOLATION_DETECTION"
        case .clientUpdate: "CLIENT_UPDATE"
        case .identityClaimSourcing: "IDENTITY_CLAIM_SOURCING"
        case .other(let value): value
        }
    }
}

extension Okta.SessionViolationDetectionPolicyRule.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionViolationDetection: Hashable, Sendable, JSON.Coded {
        @Named("policyEvaluation")
        public var policyEvaluation: Okta.SessionViolationDetectionPolicyEvaluation?

        public init(policyEvaluation: Okta.SessionViolationDetectionPolicyEvaluation? = nil) {
            self.policyEvaluation = policyEvaluation
        }
    }
}

extension Okta.SessionViolationDetectionPolicyRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.SessionViolationDetectionPolicyRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessPolicy
        case deviceSignalCollection
        case entityRisk
        case idpDiscovery
        case mfaEnroll
        case password
        case postAuthSession
        case profileEnrollment
        case signOn
        case sessionViolationDetection
        case clientUpdate
        case identityClaimSourcing
        case other(String)
    }
}

extension Okta.SessionViolationDetectionPolicyRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        @Named("sessionViolationDetection")
        public var sessionViolationDetection: Okta.SessionViolationDetectionPolicyRule.Actions.SessionViolationDetection?

        public init(sessionViolationDetection: Okta.SessionViolationDetectionPolicyRule.Actions.SessionViolationDetection? = nil) {
            self.sessionViolationDetection = sessionViolationDetection
        }
    }
}

extension Okta.SessionViolationDetectionPolicyRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var network: Okta.PolicyNetworkCondition?
        @Named("riskScore")
        public var riskScore: Okta.SessionViolationDetectionRiskScoreCondition?

        public init(network: Okta.PolicyNetworkCondition? = nil, riskScore: Okta.SessionViolationDetectionRiskScoreCondition? = nil) {
            self.network = network
            self.riskScore = riskScore
        }
    }
}
