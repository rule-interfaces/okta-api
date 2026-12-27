import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts4.Api.V1.Meta.Schemas.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkedObjects: LinkedObjects.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [Okta.LinkedObject]
            func create(_ request: OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Request.Create) async throws(Okta.Failure) -> Okta.LinkedObject
            func get(linkedObjectName: String) async throws(Okta.Failure) -> Okta.LinkedObject
            func delete(linkedObjectName: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects: HTTP.Interface {}

extension OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/schemas/user/linkedObjects"
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/meta/schemas/user/linkedObjects"
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/schemas/user/linkedObjects"
        \.linkedObjectName
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/meta/schemas/user/linkedObjects"
        \.linkedObjectName
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var associated: Okta.LinkedObjectDetails?
        public var primary: Okta.LinkedObjectDetails?
        @Named("_links")
        public var links: Okta.LinkedObjectLinksSelf?

        public init(associated: Okta.LinkedObjectDetails? = nil, primary: Okta.LinkedObjectDetails? = nil, links: Okta.LinkedObjectLinksSelf? = nil) {
            self.associated = associated
            self.primary = primary
            self.links = links
        }
    }
}
