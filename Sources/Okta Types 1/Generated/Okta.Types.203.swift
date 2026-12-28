import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyContext: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.PolicyContext.Groups
        public var user: Okta.PolicyContext.User
        public var device: Okta.PolicyContext.Device?
        public var ip: String?
        public var risk: Okta.PolicyContext.Risk?
        public var zones: Okta.PolicyContext.Zones?

        public init(
            groups: Okta.PolicyContext.Groups,
            user: Okta.PolicyContext.User,
            device: Okta.PolicyContext.Device? = nil,
            ip: String? = nil,
            risk: Okta.PolicyContext.Risk? = nil,
            zones: Okta.PolicyContext.Zones? = nil
        ) {
            self.groups = groups
            self.user = user
            self.device = device
            self.ip = ip
            self.risk = risk
            self.zones = zones
        }
    }
}

extension Okta.PolicyContext.Risk.Level {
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

extension Okta.PolicyContext.Risk.MinRiskLevel {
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

extension Okta.PolicyContext.Risk {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Okta.PolicyContext.Risk {
    public enum MinRiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Okta.PolicyContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Device: Hashable, Sendable, JSON.Coded {
        public var platform: String?
        public var registered: Bool?
        public var managed: Bool?
        @Named("assuranceId")
        public var assuranceId: String?

        public init(platform: String? = nil, registered: Bool? = nil, managed: Bool? = nil, assuranceId: String? = nil) {
            self.platform = platform
            self.registered = registered
            self.managed = managed
            self.assuranceId = assuranceId
        }
    }
}

extension Okta.PolicyContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension Okta.PolicyContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Risk: Hashable, Sendable, JSON.Coded {
        public var level: Okta.PolicyContext.Risk.Level?
        @Named("minRiskLevel")
        public var minRiskLevel: Okta.PolicyContext.Risk.MinRiskLevel?

        public init(level: Okta.PolicyContext.Risk.Level? = nil, minRiskLevel: Okta.PolicyContext.Risk.MinRiskLevel? = nil) {
            self.level = level
            self.minRiskLevel = minRiskLevel
        }
    }
}

extension Okta.PolicyContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Okta.PolicyContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Zones: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}
