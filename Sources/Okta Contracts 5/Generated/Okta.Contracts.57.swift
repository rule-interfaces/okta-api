import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Risk: Risk.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Risk.Reply.Get
            func replace(userId: String, _ request: OktaContracts5.Api.V1.Users.Risk.Request.Replace) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Okta.UserRiskPutResponse>
        }
    }
}

extension OktaContracts5.Api.V1.Users.Risk: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Risk.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "risk"
    }
}

extension OktaContracts5.Api.V1.Users.Risk.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/users"
        \.userId
        "risk"
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Risk.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Okta.UserRiskPutResponse.Codec>>, Okta.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Okta.UserRiskPutResponse.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts5.Api.V1.Users.Risk {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Risk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("riskLevel")
        public var riskLevel: OktaContracts5.Api.V1.Users.Risk.Request.Replace.RiskLevel
        @Named("riskReason")
        public var riskReason: String?

        public init(riskLevel: OktaContracts5.Api.V1.Users.Risk.Request.Replace.RiskLevel, riskReason: String? = nil) {
            self.riskLevel = riskLevel
            self.riskReason = riskReason
        }
    }
}

extension OktaContracts5.Api.V1.Users.Risk {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.Users.Risk.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case userRiskLevelExists(Okta.UserRiskLevelExists)
        indirect case userRiskLevelNone(Okta.UserRiskLevelNone)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Risk.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && (json["riskLevel"] == .string("HIGH") || json["riskLevel"] == .string("MEDIUM") || json["riskLevel"] == .string("LOW")) {
                    return .userRiskLevelExists(try Okta.UserRiskLevelExists.coder.parse(json: json))
                }
                if json.isObject && json["riskLevel"] == .string("NONE") { return .userRiskLevelNone(try Okta.UserRiskLevelNone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userRiskLevelExists(let value): try Okta.UserRiskLevelExists.coder.json(value)
                case .userRiskLevelNone(let value): try Okta.UserRiskLevelNone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Users.Risk.Request.Replace.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.Users.Risk.Request.Replace {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case other(String)
    }
}
