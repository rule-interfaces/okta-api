public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamStatus: Hashable, Sendable, JSON.Coded {
        public var status: Okta.StreamStatus.Status?
        public var streamId: String?

        public init(status: Okta.StreamStatus.Status? = nil, streamId: String? = nil) {
            self.status = status
            self.streamId = streamId
        }
    }
}

extension Okta.StreamStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Okta.StreamStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
