import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRiskPutResponse: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("riskLevel")
        public var riskLevel: Okta.UserRiskPutResponse.RiskLevel?
        @Named("_links")
        public var links: Okta.UserRiskPutResponse.Links?

        public init(reason: String? = nil, riskLevel: Okta.UserRiskPutResponse.RiskLevel? = nil, links: Okta.UserRiskPutResponse.Links? = nil) {
            self.reason = reason
            self.riskLevel = riskLevel
            self.links = links
        }
    }
}

extension Okta.UserRiskPutResponse.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "LOW": .low
            case "MEDIUM": .medium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .other(let value): value
        }
    }
}

extension Okta.UserRiskPutResponse {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case other(String)
    }
}

extension Okta.UserRiskPutResponse {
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
