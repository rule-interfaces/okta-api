import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRiskLevelNone: Hashable, Sendable, JSON.Coded {
        @Named("riskLevel")
        public var riskLevel: Okta.UserRiskLevelNone.RiskLevel?
        @Named("_links")
        public var links: Okta.UserRiskLevelNone.Links?

        public init(riskLevel: Okta.UserRiskLevelNone.RiskLevel? = nil, links: Okta.UserRiskLevelNone.Links? = nil) {
            self.riskLevel = riskLevel
            self.links = links
        }
    }
}

extension Okta.UserRiskLevelNone.RiskLevel {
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

extension Okta.UserRiskLevelNone {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case none
        case other(String)
    }
}

extension Okta.UserRiskLevelNone {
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
