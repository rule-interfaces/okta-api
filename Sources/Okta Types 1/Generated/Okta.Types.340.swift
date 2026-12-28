public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskDetectionTypesPolicyRuleCondition: Hashable, Sendable, JSON.Coded {
        public var exclude: [Okta.RiskDetectionTypesPolicyRuleCondition.Exclude]?
        public var include: [Okta.RiskDetectionTypesPolicyRuleCondition.Include]?

        public init(exclude: [Okta.RiskDetectionTypesPolicyRuleCondition.Exclude]? = nil, include: [Okta.RiskDetectionTypesPolicyRuleCondition.Include]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Okta.RiskDetectionTypesPolicyRuleCondition.Exclude {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN_REPORTED_USER_RISK": .adminReportedUserRisk
            case "BRUTE_FORCE_ATTACK": .bruteForceAttack
            case "ENTITY_CRITICAL_ACTION_FROM_HIGH_THREAT_IP": .entityCriticalActionFromHighThreatIp
            case "OKTA_THREAT_INTELLIGENCE": .oktaThreatIntelligence
            case "SECURITY_EVENTS_PROVIDER_REPORTED_RISK": .securityEventsProviderReportedRisk
            case "SESSION_INFLUENCED_USER_RISK": .sessionInfluencedUserRisk
            case "SUSPICIOUS_APP_ACCESS": .suspiciousAppAccess
            case "USER_REPORTED_SUSPICIOUS_ACTIVITY": .userReportedSuspiciousActivity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminReportedUserRisk: "ADMIN_REPORTED_USER_RISK"
        case .bruteForceAttack: "BRUTE_FORCE_ATTACK"
        case .entityCriticalActionFromHighThreatIp: "ENTITY_CRITICAL_ACTION_FROM_HIGH_THREAT_IP"
        case .oktaThreatIntelligence: "OKTA_THREAT_INTELLIGENCE"
        case .securityEventsProviderReportedRisk: "SECURITY_EVENTS_PROVIDER_REPORTED_RISK"
        case .sessionInfluencedUserRisk: "SESSION_INFLUENCED_USER_RISK"
        case .suspiciousAppAccess: "SUSPICIOUS_APP_ACCESS"
        case .userReportedSuspiciousActivity: "USER_REPORTED_SUSPICIOUS_ACTIVITY"
        case .other(let value): value
        }
    }
}

extension Okta.RiskDetectionTypesPolicyRuleCondition.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN_REPORTED_USER_RISK": .adminReportedUserRisk
            case "BRUTE_FORCE_ATTACK": .bruteForceAttack
            case "ENTITY_CRITICAL_ACTION_FROM_HIGH_THREAT_IP": .entityCriticalActionFromHighThreatIp
            case "OKTA_THREAT_INTELLIGENCE": .oktaThreatIntelligence
            case "SECURITY_EVENTS_PROVIDER_REPORTED_RISK": .securityEventsProviderReportedRisk
            case "SESSION_INFLUENCED_USER_RISK": .sessionInfluencedUserRisk
            case "SUSPICIOUS_APP_ACCESS": .suspiciousAppAccess
            case "USER_REPORTED_SUSPICIOUS_ACTIVITY": .userReportedSuspiciousActivity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminReportedUserRisk: "ADMIN_REPORTED_USER_RISK"
        case .bruteForceAttack: "BRUTE_FORCE_ATTACK"
        case .entityCriticalActionFromHighThreatIp: "ENTITY_CRITICAL_ACTION_FROM_HIGH_THREAT_IP"
        case .oktaThreatIntelligence: "OKTA_THREAT_INTELLIGENCE"
        case .securityEventsProviderReportedRisk: "SECURITY_EVENTS_PROVIDER_REPORTED_RISK"
        case .sessionInfluencedUserRisk: "SESSION_INFLUENCED_USER_RISK"
        case .suspiciousAppAccess: "SUSPICIOUS_APP_ACCESS"
        case .userReportedSuspiciousActivity: "USER_REPORTED_SUSPICIOUS_ACTIVITY"
        case .other(let value): value
        }
    }
}

extension Okta.RiskDetectionTypesPolicyRuleCondition {
    public enum Exclude: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminReportedUserRisk
        case bruteForceAttack
        case entityCriticalActionFromHighThreatIp
        case oktaThreatIntelligence
        case securityEventsProviderReportedRisk
        case sessionInfluencedUserRisk
        case suspiciousAppAccess
        case userReportedSuspiciousActivity
        case other(String)
    }
}

extension Okta.RiskDetectionTypesPolicyRuleCondition {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminReportedUserRisk
        case bruteForceAttack
        case entityCriticalActionFromHighThreatIp
        case oktaThreatIntelligence
        case securityEventsProviderReportedRisk
        case sessionInfluencedUserRisk
        case suspiciousAppAccess
        case userReportedSuspiciousActivity
        case other(String)
    }
}
