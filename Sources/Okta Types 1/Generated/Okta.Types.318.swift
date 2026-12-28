import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogRisk: Hashable, Sendable, JSON.Coded {
        @Named("detectionName")
        public var detectionName: String?
        public var issuer: String?
        public var level: Okta.LogRisk.Level?
        @Named("previousLevel")
        public var previousLevel: Okta.LogRisk.PreviousLevel?
        public var reasons: [String]?

        public init(detectionName: String? = nil, issuer: String? = nil, level: Okta.LogRisk.Level? = nil, previousLevel: Okta.LogRisk.PreviousLevel? = nil, reasons: [String]? = nil) {
            self.detectionName = detectionName
            self.issuer = issuer
            self.level = level
            self.previousLevel = previousLevel
            self.reasons = reasons
        }
    }
}

extension Okta.LogRisk.Level {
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

extension Okta.LogRisk.PreviousLevel {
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

extension Okta.LogRisk {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Okta.LogRisk {
    public enum PreviousLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
