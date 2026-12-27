import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Meta {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uischemas: Uischemas.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [Okta.UISchemasResponseObject]
            func create(_ request: OktaContracts4.Api.V1.Meta.Uischemas.Request.Create) async throws(Okta.Failure) -> Okta.UISchemasResponseObject
            func get(id: String) async throws(Okta.Failure) -> Okta.UISchemasResponseObject
            func replace(id: String, _ request: OktaContracts4.Api.V1.Meta.Uischemas.Request.Replace) async throws(Okta.Failure) -> Okta.UISchemasResponseObject
            func delete(id: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Uischemas: HTTP.Interface {}

extension OktaContracts4.Api.V1.Meta.Uischemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/uischemas"
    }
}

extension OktaContracts4.Api.V1.Meta.Uischemas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/meta/uischemas"
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Uischemas.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Uischemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/uischemas"
        \.id
    }
}

extension OktaContracts4.Api.V1.Meta.Uischemas.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/meta/uischemas"
        \.id
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Uischemas.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Uischemas.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/meta/uischemas"
        \.id
    }
}

extension OktaContracts4.Api.V1.Meta.Uischemas {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Meta.Uischemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("uiSchema")
        public var uiSchema: Okta.UISchemaObject?

        public init(uiSchema: Okta.UISchemaObject? = nil) {
            self.uiSchema = uiSchema
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Uischemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("uiSchema")
        public var uiSchema: Okta.UISchemaObject?

        public init(uiSchema: Okta.UISchemaObject? = nil) {
            self.uiSchema = uiSchema
        }
    }
}
