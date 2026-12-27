import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentPoolUpdate: Hashable, Sendable, JSON.Coded {
        public var agents: [Okta.Agent]?
        @Named("agentType")
        public var agentType: Okta.AgentPoolUpdate.AgentType?
        public var enabled: Bool?
        public var id: String?
        public var name: String?
        @Named("notifyAdmin")
        public var notifyAdmin: Bool?
        public var reason: String?
        public var schedule: Okta.AutoUpdateSchedule?
        @Named("sortOrder")
        public var sortOrder: Int64?
        public var status: Okta.AgentPoolUpdate.Status?
        @Named("targetVersion")
        public var targetVersion: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            agents: [Okta.Agent]? = nil,
            agentType: Okta.AgentPoolUpdate.AgentType? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            name: String? = nil,
            notifyAdmin: Bool? = nil,
            reason: String? = nil,
            schedule: Okta.AutoUpdateSchedule? = nil,
            sortOrder: Int64? = nil,
            status: Okta.AgentPoolUpdate.Status? = nil,
            targetVersion: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.agents = agents
            self.agentType = agentType
            self.enabled = enabled
            self.id = id
            self.name = name
            self.notifyAdmin = notifyAdmin
            self.reason = reason
            self.schedule = schedule
            self.sortOrder = sortOrder
            self.status = status
            self.targetVersion = targetVersion
            self.links = links
        }
    }
}

extension Okta.AgentPoolUpdate.AgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AD": .ad
            case "IWA": .iwa
            case "LDAP": .ldap
            case "MFA": .mfa
            case "OPP": .opp
            case "RUM": .rum
            case "Radius": .radius
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ad: "AD"
        case .iwa: "IWA"
        case .ldap: "LDAP"
        case .mfa: "MFA"
        case .opp: "OPP"
        case .rum: "RUM"
        case .radius: "Radius"
        case .other(let value): value
        }
    }
}

extension Okta.AgentPoolUpdate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "InProgress": .inProgress
            case "Paused": .paused
            case "Scheduled": .scheduled
            case "Success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .inProgress: "InProgress"
        case .paused: "Paused"
        case .scheduled: "Scheduled"
        case .success: "Success"
        case .other(let value): value
        }
    }
}

extension Okta.AgentPoolUpdate {
    public enum AgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ad
        case iwa
        case ldap
        case mfa
        case opp
        case rum
        case radius
        case other(String)
    }
}

extension Okta.AgentPoolUpdate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case failed
        case inProgress
        case paused
        case scheduled
        case success
        case other(String)
    }
}
