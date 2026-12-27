import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentPoolUpdateSettingResponse: Hashable, Sendable, JSON.Coded {
        @Named("agentType")
        public var agentType: Okta.AgentPoolUpdateSettingResponse.AgentType?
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
        public var releaseChannel: Okta.AgentPoolUpdateSettingResponse.ReleaseChannel?

        public init(
            agentType: Okta.AgentPoolUpdateSettingResponse.AgentType? = nil,
            continueOnError: Bool? = nil,
            latestVersion: String? = nil,
            minimalSupportedVersion: String? = nil,
            poolId: String? = nil,
            poolName: String? = nil,
            releaseChannel: Okta.AgentPoolUpdateSettingResponse.ReleaseChannel? = nil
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

extension Okta.AgentPoolUpdateSettingResponse.AgentType {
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

extension Okta.AgentPoolUpdateSettingResponse.ReleaseChannel {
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

extension Okta.AgentPoolUpdateSettingResponse {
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

extension Okta.AgentPoolUpdateSettingResponse {
    public enum ReleaseChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beta
        case ea
        case ga
        case test
        case other(String)
    }
}
