public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CasesValue: CasesValue.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.OktaSupportCases
            func update(caseNumber: String, _ request: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update) async throws(Okta.Failure) -> Okta.OktaSupportCase
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/privacy/oktaSupport/cases"
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/org/privacy/oktaSupport/cases"
        \.caseNumber
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.self)
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("caseNumber")
        public var caseNumber: String?
        public var impersonation: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.Impersonation?
        @Named("selfAssigned")
        public var selfAssigned: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.SelfAssigned?
        public var subject: String?

        public init(
            caseNumber: String? = nil,
            impersonation: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.Impersonation? = nil,
            selfAssigned: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.SelfAssigned? = nil,
            subject: String? = nil
        ) {
            self.caseNumber = caseNumber
            self.impersonation = impersonation
            self.selfAssigned = selfAssigned
            self.subject = subject
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.Impersonation.Status {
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

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.Impersonation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case notRequested
        case requested
        case other(String)
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.SelfAssigned.Status {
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

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.SelfAssigned {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notRequired
        case requested
        case other(String)
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impersonation: Hashable, Sendable, JSON.Coded {
        public var status: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.Impersonation.Status?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.Impersonation.Status? = nil, expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.expiration = expiration
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfAssigned: Hashable, Sendable, JSON.Coded {
        public var status: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.SelfAssigned.Status?

        public init(status: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Request.Update.SelfAssigned.Status? = nil) {
            self.status = status
        }
    }
}
