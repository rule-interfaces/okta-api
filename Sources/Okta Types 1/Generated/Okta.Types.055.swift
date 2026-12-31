public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentitySourceSession: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("identitySourceId")
        public var identitySourceId: String?
        @Named("importType")
        public var importType: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Okta.IdentitySourceSession.Status?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            identitySourceId: String? = nil,
            importType: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Okta.IdentitySourceSession.Status? = nil
        ) {
            self.created = created
            self.id = id
            self.identitySourceId = identitySourceId
            self.importType = importType
            self.lastUpdated = lastUpdated
            self.status = status
        }
    }
}

extension Okta.IdentitySourceSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLOSED": .closed
            case "COMPLETED": .completed
            case "CREATED": .created
            case "ERROR": .error
            case "EXPIRED": .expired
            case "IN_PROGRESS": .inProgress
            case "TRIGGERED": .triggered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "CLOSED"
        case .completed: "COMPLETED"
        case .created: "CREATED"
        case .error: "ERROR"
        case .expired: "EXPIRED"
        case .inProgress: "IN_PROGRESS"
        case .triggered: "TRIGGERED"
        case .other(let value): value
        }
    }
}

extension Okta.IdentitySourceSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case completed
        case created
        case error
        case expired
        case inProgress
        case triggered
        case other(String)
    }
}
