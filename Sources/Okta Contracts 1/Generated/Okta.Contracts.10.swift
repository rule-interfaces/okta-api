public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1.Apps.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            var jwks: OktaContracts1.Api.V1.Apps.Connections.Default.Jwks { get }
            var lifecycle: OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle { get }
            func get(appId: String) async throws(Okta.Failure) -> Okta.ProvisioningConnectionResponse
            func create(
                appId: String,
                _ query: OktaContracts1.Api.V1.Apps.Connections.Default.Request.CreateQuery,
                _ request: OktaContracts1.Api.V1.Apps.Connections.Default.Request.CreateBody
            ) async throws(Okta.Failure) -> Okta.ProvisioningConnectionResponse
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "connections/default"
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "connections/default"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Connections.Default.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Connections.Default.Request.CreateBody.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var activate: Bool?

        public init(activate: Bool? = nil) {
            self.activate = activate
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case provisioningConnectionTokenRequest(Okta.ProvisioningConnectionTokenRequest)
        indirect case provisioningConnectionOauthRequest(Okta.ProvisioningConnectionOauthRequest)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Connections.Default.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Okta.has(json, ["profile"]) {
                    do throws(JSON.Error) {
                        return .provisioningConnectionTokenRequest(try Okta.ProvisioningConnectionTokenRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Okta.has(json, ["profile"]) { return .provisioningConnectionOauthRequest(try Okta.ProvisioningConnectionOauthRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provisioningConnectionTokenRequest(let value): try Okta.ProvisioningConnectionTokenRequest.coder.json(value)
                case .provisioningConnectionOauthRequest(let value): try Okta.ProvisioningConnectionOauthRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
