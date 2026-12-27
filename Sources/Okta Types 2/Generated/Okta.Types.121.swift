import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var channels: [String]?
        @Named("notificationType")
        public var notificationType: Okta.Subscription.NotificationType?
        public var status: Okta.Subscription.Status?
        @Named("_links")
        public var links: Okta.Subscription.Links?

        public init(channels: [String]? = nil, notificationType: Okta.Subscription.NotificationType? = nil, status: Okta.Subscription.Status? = nil, links: Okta.Subscription.Links? = nil) {
            self.channels = channels
            self.notificationType = notificationType
            self.status = status
            self.links = links
        }
    }
}

extension Okta.Subscription.NotificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD_AGENT": .adAgent
            case "AGENT_AUTO_UPDATE_NOTIFICATION": .agentAutoUpdateNotification
            case "AGENT_AUTO_UPDATE_NOTIFICATION_LDAP": .agentAutoUpdateNotificationLdap
            case "APP_IMPORT": .appImport
            case "CONNECTOR_AGENT": .connectorAgent
            case "IWA_AGENT": .iwaAgent
            case "LDAP_AGENT": .ldapAgent
            case "OKTA_ANNOUNCEMENT": .oktaAnnouncement
            case "OKTA_UPDATE": .oktaUpdate
            case "RATELIMIT_NOTIFICATION": .ratelimitNotification
            case "REPORT_SUSPICIOUS_ACTIVITY": .reportSuspiciousActivity
            case "USER_DEPROVISION": .userDeprovision
            case "USER_LOCKED_OUT": .userLockedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adAgent: "AD_AGENT"
        case .agentAutoUpdateNotification: "AGENT_AUTO_UPDATE_NOTIFICATION"
        case .agentAutoUpdateNotificationLdap: "AGENT_AUTO_UPDATE_NOTIFICATION_LDAP"
        case .appImport: "APP_IMPORT"
        case .connectorAgent: "CONNECTOR_AGENT"
        case .iwaAgent: "IWA_AGENT"
        case .ldapAgent: "LDAP_AGENT"
        case .oktaAnnouncement: "OKTA_ANNOUNCEMENT"
        case .oktaUpdate: "OKTA_UPDATE"
        case .ratelimitNotification: "RATELIMIT_NOTIFICATION"
        case .reportSuspiciousActivity: "REPORT_SUSPICIOUS_ACTIVITY"
        case .userDeprovision: "USER_DEPROVISION"
        case .userLockedOut: "USER_LOCKED_OUT"
        case .other(let value): value
        }
    }
}

extension Okta.Subscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribed": .subscribed
            case "unsubscribed": .unsubscribed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribed: "subscribed"
        case .unsubscribed: "unsubscribed"
        case .other(let value): value
        }
    }
}

extension Okta.Subscription {
    public enum NotificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adAgent
        case agentAutoUpdateNotification
        case agentAutoUpdateNotificationLdap
        case appImport
        case connectorAgent
        case iwaAgent
        case ldapAgent
        case oktaAnnouncement
        case oktaUpdate
        case ratelimitNotification
        case reportSuspiciousActivity
        case userDeprovision
        case userLockedOut
        case other(String)
    }
}

extension Okta.Subscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case unsubscribed
        case other(String)
    }
}

extension Okta.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil) {
            self.`self` = _self
        }
    }
}
