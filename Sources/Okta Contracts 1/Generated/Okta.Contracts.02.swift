import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts1.Api.V1.AgentPools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Updates: Updates.Interface, Sendable {
        public protocol Interface {
            var settings: OktaContracts1.Api.V1.AgentPools.Updates.Settings { get }
            func list(poolId: String, _ query: OktaContracts1.Api.V1.AgentPools.Updates.Request.ListQuery) async throws(Okta.Failure) -> [Okta.AgentPoolUpdate]
            func create(poolId: String, _ request: OktaContracts1.Api.V1.AgentPools.Updates.Request.Create) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func get(poolId: String, updateId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func update(poolId: String, updateId: String, _ request: OktaContracts1.Api.V1.AgentPools.Updates.Request.Update) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func delete(poolId: String, updateId: String) async throws(Okta.Failure)
            func activate(poolId: String, updateId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func deactivate(poolId: String, updateId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func pause(poolId: String, updateId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func resume(poolId: String, updateId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func retry(poolId: String, updateId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
            func stop(poolId: String, updateId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdate
        }
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates: HTTP.Interface {}

extension OktaContracts1.Api.V1.AgentPools.Updates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agentPools"
        \.poolId
        "updates"
        HTTP.Query.form(OktaContracts1.Api.V1.AgentPools.Updates.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates"
        HTTP.Body.json(OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/agentPools/{}/updates/settings")
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v1/agentPools/{}/updates/settings")
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
        HTTP.Body.json(OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.self)
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
        "activate"
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
        "deactivate"
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
        "pause"
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
        "resume"
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
        "retry"
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates"
        \.updateId
        "stop"
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates {
    public enum Request {}
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scheduled: Bool?

        public init(scheduled: Bool? = nil) {
            self.scheduled = scheduled
        }
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agents: [Okta.Agent]?
        @Named("agentType")
        public var agentType: OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.AgentType?
        public var enabled: Bool?
        public var id: String?
        public var name: String?
        @Named("notifyAdmin")
        public var notifyAdmin: Bool?
        public var reason: String?
        public var schedule: Okta.AutoUpdateSchedule?
        @Named("sortOrder")
        public var sortOrder: Int64?
        public var status: OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.Status?
        @Named("targetVersion")
        public var targetVersion: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            agents: [Okta.Agent]? = nil,
            agentType: OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.AgentType? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            name: String? = nil,
            notifyAdmin: Bool? = nil,
            reason: String? = nil,
            schedule: Okta.AutoUpdateSchedule? = nil,
            sortOrder: Int64? = nil,
            status: OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.Status? = nil,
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var agents: [Okta.Agent]?
        @Named("agentType")
        public var agentType: OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.AgentType?
        public var enabled: Bool?
        public var id: String?
        public var name: String?
        @Named("notifyAdmin")
        public var notifyAdmin: Bool?
        public var reason: String?
        public var schedule: Okta.AutoUpdateSchedule?
        @Named("sortOrder")
        public var sortOrder: Int64?
        public var status: OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.Status?
        @Named("targetVersion")
        public var targetVersion: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            agents: [Okta.Agent]? = nil,
            agentType: OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.AgentType? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            name: String? = nil,
            notifyAdmin: Bool? = nil,
            reason: String? = nil,
            schedule: Okta.AutoUpdateSchedule? = nil,
            sortOrder: Int64? = nil,
            status: OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.Status? = nil,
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.AgentType {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.Status {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Create {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Create {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.AgentType {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.Status {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Update {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Request.Update {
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
