public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaSupportCase: Hashable, Sendable, JSON.Coded {
        @Named("caseNumber")
        public var caseNumber: String?
        public var impersonation: Okta.OktaSupportCase.Impersonation?
        @Named("selfAssigned")
        public var selfAssigned: Okta.OktaSupportCase.SelfAssigned?
        public var subject: String?

        public init(caseNumber: String? = nil, impersonation: Okta.OktaSupportCase.Impersonation? = nil, selfAssigned: Okta.OktaSupportCase.SelfAssigned? = nil, subject: String? = nil) {
            self.caseNumber = caseNumber
            self.impersonation = impersonation
            self.selfAssigned = selfAssigned
            self.subject = subject
        }
    }
}

extension Okta.OktaSupportCase.Impersonation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            case "NOT_REQUESTED": .notRequested
            case "REQUESTED": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .notRequested: "NOT_REQUESTED"
        case .requested: "REQUESTED"
        case .other(let value): value
        }
    }
}

extension Okta.OktaSupportCase.Impersonation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case notRequested
        case requested
        case other(String)
    }
}

extension Okta.OktaSupportCase.SelfAssigned.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "NOT_REQUIRED": .notRequired
            case "REQUESTED": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .notRequired: "NOT_REQUIRED"
        case .requested: "REQUESTED"
        case .other(let value): value
        }
    }
}

extension Okta.OktaSupportCase.SelfAssigned {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notRequired
        case requested
        case other(String)
    }
}

extension Okta.OktaSupportCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impersonation: Hashable, Sendable, JSON.Coded {
        public var status: Okta.OktaSupportCase.Impersonation.Status?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Okta.OktaSupportCase.Impersonation.Status? = nil, expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.expiration = expiration
        }
    }
}

extension Okta.OktaSupportCase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfAssigned: Hashable, Sendable, JSON.Coded {
        public var status: Okta.OktaSupportCase.SelfAssigned.Status?

        public init(status: Okta.OktaSupportCase.SelfAssigned.Status? = nil) {
            self.status = status
        }
    }
}
