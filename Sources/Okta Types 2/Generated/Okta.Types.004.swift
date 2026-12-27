import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Agent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("isHidden")
        public var isHidden: Bool?
        @Named("isLatestGAedVersion")
        public var isLatestGAedVersion: Bool?
        @Named("lastConnection")
        public var lastConnection: Int64?
        public var name: String?
        @Named("operationalStatus")
        public var operationalStatus: Okta.Agent.OperationalStatus?
        @Named("poolId")
        public var poolId: String?
        public var type: Okta.Agent.TypeValue?
        @Named("updateMessage")
        public var updateMessage: String?
        @Named("updateStatus")
        public var updateStatus: Okta.Agent.UpdateStatus?
        public var version: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            id: String? = nil,
            isHidden: Bool? = nil,
            isLatestGAedVersion: Bool? = nil,
            lastConnection: Int64? = nil,
            name: String? = nil,
            operationalStatus: Okta.Agent.OperationalStatus? = nil,
            poolId: String? = nil,
            type: Okta.Agent.TypeValue? = nil,
            updateMessage: String? = nil,
            updateStatus: Okta.Agent.UpdateStatus? = nil,
            version: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.id = id
            self.isHidden = isHidden
            self.isLatestGAedVersion = isLatestGAedVersion
            self.lastConnection = lastConnection
            self.name = name
            self.operationalStatus = operationalStatus
            self.poolId = poolId
            self.type = type
            self.updateMessage = updateMessage
            self.updateStatus = updateStatus
            self.version = version
            self.links = links
        }
    }
}

extension Okta.Agent.OperationalStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEGRADED": .degraded
            case "DISRUPTED": .disrupted
            case "INACTIVE": .inactive
            case "OPERATIONAL": .operational
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .degraded: "DEGRADED"
        case .disrupted: "DISRUPTED"
        case .inactive: "INACTIVE"
        case .operational: "OPERATIONAL"
        case .other(let value): value
        }
    }
}

extension Okta.Agent.TypeValue {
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

extension Okta.Agent.UpdateStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "InProgress": .inProgress
            case "PendingCompletion": .pendingCompletion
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
        case .pendingCompletion: "PendingCompletion"
        case .scheduled: "Scheduled"
        case .success: "Success"
        case .other(let value): value
        }
    }
}

extension Okta.Agent {
    public enum OperationalStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case degraded
        case disrupted
        case inactive
        case operational
        case other(String)
    }
}

extension Okta.Agent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Okta.Agent {
    public enum UpdateStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case failed
        case inProgress
        case pendingCompletion
        case scheduled
        case success
        case other(String)
    }
}
