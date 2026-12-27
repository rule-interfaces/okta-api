import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationUniversalLogout: Hashable, Sendable, JSON.Coded {
        @Named("identityStack")
        public var identityStack: Okta.ApplicationUniversalLogout.IdentityStack?
        public var `protocol`: Okta.ApplicationUniversalLogout.ProtocolValue?
        public var status: Okta.ApplicationUniversalLogout.Status?
        @Named("supportType")
        public var supportType: Okta.ApplicationUniversalLogout.SupportType?

        public init(
            identityStack: Okta.ApplicationUniversalLogout.IdentityStack? = nil,
            protocol: Okta.ApplicationUniversalLogout.ProtocolValue? = nil,
            status: Okta.ApplicationUniversalLogout.Status? = nil,
            supportType: Okta.ApplicationUniversalLogout.SupportType? = nil
        ) {
            self.identityStack = identityStack
            self.`protocol` = `protocol`
            self.status = status
            self.supportType = supportType
        }
    }
}

extension Okta.ApplicationUniversalLogout.IdentityStack {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHARED": .shared
            case "NOT_SHARED": .notShared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shared: "SHARED"
        case .notShared: "NOT_SHARED"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationUniversalLogout.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROPRIETARY": .proprietary
            case "GLOBAL_TOKEN_REVOCATION": .globalTokenRevocation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proprietary: "PROPRIETARY"
        case .globalTokenRevocation: "GLOBAL_TOKEN_REVOCATION"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationUniversalLogout.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            case "UNSUPPORTED": .unsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .unsupported: "UNSUPPORTED"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationUniversalLogout.SupportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL": .full
            case "PARTIAL": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "FULL"
        case .partial: "PARTIAL"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationUniversalLogout {
    public enum IdentityStack: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shared
        case notShared
        case other(String)
    }
}

extension Okta.ApplicationUniversalLogout {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proprietary
        case globalTokenRevocation
        case other(String)
    }
}

extension Okta.ApplicationUniversalLogout {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case unsupported
        case other(String)
    }
}

extension Okta.ApplicationUniversalLogout {
    public enum SupportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case other(String)
    }
}
