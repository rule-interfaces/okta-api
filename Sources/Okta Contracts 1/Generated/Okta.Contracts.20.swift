import Coder_Macros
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
public import Okta_Types_1

extension OktaContracts1.Api.V1.Apps.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var generate: OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate { get }
            func list(appId: String) async throws(Okta.Failure) -> [Okta.JsonWebKey]
            func get(appId: String, keyId: String) async throws(Okta.Failure) -> Okta.JsonWebKey
            func clone(appId: String, keyId: String, _ query: OktaContracts1.Api.V1.Apps.Credentials.Keys.Request.CloneQuery) async throws(Okta.Failure) -> Okta.JsonWebKey
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/keys"
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "credentials/keys"
        \.keyId
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/keys"
        \.keyId
        "clone"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Credentials.Keys.Request.CloneQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CloneQuery: Hashable, Sendable, Form.Coded {
        @Named("targetAid")
        public var targetAid: String

        public init(targetAid: String) {
            self.targetAid = targetAid
        }
    }
}
