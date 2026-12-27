import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts1.Api.V1.AgentPools.Updates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(poolId: String) async throws(Okta.Failure) -> Okta.AgentPoolUpdateSettingResponse
            func create(poolId: String, _ request: OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create) async throws(Okta.Failure) -> Okta.AgentPoolUpdateSettingResponse
        }
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings: HTTP.Interface {}

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agentPools"
        \.poolId
        "updates/settings"
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agentPools"
        \.poolId
        "updates/settings"
        HTTP.Body.json(OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings {
    public enum Request {}
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("agentType")
        public var agentType: OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.AgentType
        @Named("continueOnError")
        public var continueOnError: Bool?
        @Named("latestVersion")
        public var latestVersion: String?
        @Named("minimalSupportedVersion")
        public var minimalSupportedVersion: String?
        @Named("poolId")
        public var poolId: String?
        @Named("poolName")
        public var poolName: String?
        @Named("releaseChannel")
        public var releaseChannel: OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.ReleaseChannel?

        public init(
            agentType: OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.AgentType,
            continueOnError: Bool? = nil,
            latestVersion: String? = nil,
            minimalSupportedVersion: String? = nil,
            poolId: String? = nil,
            poolName: String? = nil,
            releaseChannel: OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.ReleaseChannel? = nil
        ) {
            self.agentType = agentType
            self.continueOnError = continueOnError
            self.latestVersion = latestVersion
            self.minimalSupportedVersion = minimalSupportedVersion
            self.poolId = poolId
            self.poolName = poolName
            self.releaseChannel = releaseChannel
        }
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.AgentType {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.ReleaseChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BETA": .beta
            case "EA": .ea
            case "GA": .ga
            case "TEST": .test
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beta: "BETA"
        case .ea: "EA"
        case .ga: "GA"
        case .test: "TEST"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create {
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

extension OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create {
    public enum ReleaseChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beta
        case ea
        case ga
        case test
        case other(String)
    }
}
