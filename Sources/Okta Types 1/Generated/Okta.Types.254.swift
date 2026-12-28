import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportScheduleObject: Hashable, Sendable, JSON.Coded {
        @Named("fullImport")
        public var fullImport: Okta.ImportScheduleSettings?
        @Named("incrementalImport")
        public var incrementalImport: Okta.ImportScheduleSettings?
        public var status: Okta.ImportScheduleObject.Status?

        public init(fullImport: Okta.ImportScheduleSettings? = nil, incrementalImport: Okta.ImportScheduleSettings? = nil, status: Okta.ImportScheduleObject.Status? = nil) {
            self.fullImport = fullImport
            self.incrementalImport = incrementalImport
            self.status = status
        }
    }
}

extension Okta.ImportScheduleObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension Okta.ImportScheduleObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
