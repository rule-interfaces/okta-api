import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRiskLevelExists: Hashable, Sendable, JSON.Coded {
        @Named("riskLevel")
        public var riskLevel: Okta.UserRiskLevelExists.RiskLevel?
        @Named("_links")
        public var links: Okta.UserRiskLevelExists.Links?
        public var reason: String?

        public init(riskLevel: Okta.UserRiskLevelExists.RiskLevel? = nil, links: Okta.UserRiskLevelExists.Links? = nil, reason: String? = nil) {
            self.riskLevel = riskLevel
            self.links = links
            self.reason = reason
        }
    }
}

extension Okta.UserRiskLevelExists.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "LOW": .low
            case "MEDIUM": .medium
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Okta.UserRiskLevelExists {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case none
        case other(String)
    }
}

extension Okta.UserRiskLevelExists {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var user: Okta.HrefObjectUserLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, user: Okta.HrefObjectUserLink? = nil) {
            self.`self` = _self
            self.user = user
        }
    }
}
