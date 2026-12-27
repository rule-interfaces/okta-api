public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts1.Api.V1.Apps.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle { get }
            func list(appId: String) async throws(Okta.Failure) -> [Okta.OAuth2ClientSecret]
            func create(appId: String, _ request: OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create) async throws(Okta.Failure) -> Okta.OAuth2ClientSecret
            func get(appId: String, secretId: String) async throws(Okta.Failure) -> Okta.OAuth2ClientSecret
            func delete(appId: String, secretId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/secrets"
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/secrets"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/secrets"
        \.secretId
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "credentials/secrets"
        \.secretId
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String?
        public var status: OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create.Status?

        public init(clientSecret: String? = nil, status: OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create.Status? = nil) {
            self.clientSecret = clientSecret
            self.status = status
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Secrets.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
