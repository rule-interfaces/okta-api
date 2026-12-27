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
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts.API.Integrations.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiServices: ApiServices.Interface, Sendable {
        public protocol Interface {
            var credentials: OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials { get }
            func list(_ query: OktaContracts.API.Integrations.Api.V1.ApiServices.Request.ListQuery) async throws(Okta.Failure) -> [Okta.APIServiceIntegrationInstance]
            func create(_ request: OktaContracts.API.Integrations.Api.V1.ApiServices.Request.Create) async throws(Okta.Failure) -> Okta.PostAPIServiceIntegrationInstance
            func get(apiServiceId: String) async throws(Okta.Failure) -> Okta.APIServiceIntegrationInstance
            func delete(apiServiceId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices: HTTP.Interface {}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "integrations/api/v1/api-services"
        HTTP.Query.form(OktaContracts.API.Integrations.Api.V1.ApiServices.Request.ListQuery.self)
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "integrations/api/v1/api-services"
        HTTP.Body.json(OktaContracts.API.Integrations.Api.V1.ApiServices.Request.Create.self)
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "integrations/api/v1/api-services"
        \.apiServiceId
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "integrations/api/v1/api-services"
        \.apiServiceId
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices {
    public enum Request {}
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("grantedScopes")
        public var grantedScopes: [String]
        public var type: String
        public var properties: [String: OktaContracts.API.Integrations.Api.V1.ApiServices.Request.Create.Properties]?

        public init(grantedScopes: [String], type: String, properties: [String: OktaContracts.API.Integrations.Api.V1.ApiServices.Request.Create.Properties]? = nil) {
            self.grantedScopes = grantedScopes
            self.type = type
            self.properties = properties
        }
    }
}

extension OktaContracts.API.Integrations.Api.V1.ApiServices.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}
