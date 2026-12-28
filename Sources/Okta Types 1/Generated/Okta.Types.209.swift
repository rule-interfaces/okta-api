import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionViolationDetectionRiskScoreCondition: Hashable, Sendable, JSON.Coded {
        @Named("minRiskLevel")
        public var minRiskLevel: Okta.SessionViolationDetectionRiskScoreCondition.MinRiskLevel

        public init(minRiskLevel: Okta.SessionViolationDetectionRiskScoreCondition.MinRiskLevel) {
            self.minRiskLevel = minRiskLevel
        }
    }
}

extension Okta.SessionViolationDetectionRiskScoreCondition.MinRiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Okta.SessionViolationDetectionRiskScoreCondition {
    public enum MinRiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
