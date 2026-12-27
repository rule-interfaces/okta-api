public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classification: Classification.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Okta.Failure) -> Okta.UserClassification
            func replace(userId: String, _ request: OktaContracts5.Api.V1.Users.Classification.Request.Replace) async throws(Okta.Failure) -> Okta.UserClassification
        }
    }
}

extension OktaContracts5.Api.V1.Users.Classification: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Classification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "classification"
    }
}

extension OktaContracts5.Api.V1.Users.Classification.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/users"
        \.userId
        "classification"
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Classification.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.Users.Classification {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Classification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: OktaContracts5.Api.V1.Users.Classification.Request.Replace.TypeValue?

        public init(type: OktaContracts5.Api.V1.Users.Classification.Request.Replace.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.Users.Classification.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LITE": .lite
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lite: "LITE"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.Users.Classification.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lite
        case standard
        case other(String)
    }
}
