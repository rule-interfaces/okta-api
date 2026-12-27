import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentPool: Hashable, Sendable, JSON.Coded {
        public var agents: [Okta.Agent]?
        @Named("disruptedAgents")
        public var disruptedAgents: Int64?
        public var id: String?
        @Named("inactiveAgents")
        public var inactiveAgents: Int64?
        public var name: String?
        @Named("operationalStatus")
        public var operationalStatus: Okta.AgentPool.OperationalStatus?
        public var type: Okta.AgentPool.TypeValue?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            agents: [Okta.Agent]? = nil,
            disruptedAgents: Int64? = nil,
            id: String? = nil,
            inactiveAgents: Int64? = nil,
            name: String? = nil,
            operationalStatus: Okta.AgentPool.OperationalStatus? = nil,
            type: Okta.AgentPool.TypeValue? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.agents = agents
            self.disruptedAgents = disruptedAgents
            self.id = id
            self.inactiveAgents = inactiveAgents
            self.name = name
            self.operationalStatus = operationalStatus
            self.type = type
            self.links = links
        }
    }
}

extension Okta.AgentPool.OperationalStatus {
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

extension Okta.AgentPool.TypeValue {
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

extension Okta.AgentPool {
    public enum OperationalStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case degraded
        case disrupted
        case inactive
        case operational
        case other(String)
    }
}

extension Okta.AgentPool {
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
