import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelephonyResponse: Hashable, Sendable, JSON.Coded {
        public var commands: [Okta.TelephonyResponse.Commands]?

        public init(commands: [Okta.TelephonyResponse.Commands]? = nil) {
            self.commands = commands
        }
    }
}

extension Okta.TelephonyResponse.Commands.Value.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESSFUL": .successful
            case "PENDING": .pending
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .successful: "SUCCESSFUL"
        case .pending: "PENDING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Okta.TelephonyResponse.Commands.Value {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case successful
        case pending
        case failed
        case other(String)
    }
}

extension Okta.TelephonyResponse.Commands {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var status: Okta.TelephonyResponse.Commands.Value.Status?
        public var provider: String?
        @Named("transactionId")
        public var transactionId: String?
        @Named("transactionMetadata")
        public var transactionMetadata: String?

        public init(status: Okta.TelephonyResponse.Commands.Value.Status? = nil, provider: String? = nil, transactionId: String? = nil, transactionMetadata: String? = nil) {
            self.status = status
            self.provider = provider
            self.transactionId = transactionId
            self.transactionMetadata = transactionMetadata
        }
    }
}

extension Okta.TelephonyResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var value: [Okta.TelephonyResponse.Commands.Value]?

        public init(type: String? = nil, value: [Okta.TelephonyResponse.Commands.Value]? = nil) {
            self.type = type
            self.value = value
        }
    }
}
