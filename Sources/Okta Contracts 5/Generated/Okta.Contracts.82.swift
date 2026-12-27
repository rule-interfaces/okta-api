public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkedObjects: LinkedObjects.Interface, Sendable {
        public protocol Interface {
            func replace(userId: String, relationshipName: String, primaryUserId: String) async throws(Okta.Failure)
            func list(userId: String, relationshipName: String) async throws(Okta.Failure) -> [Okta.ResponseLinks]
            func delete(userId: String, relationshipName: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.LinkedObjects: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.LinkedObjects.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/users"
        \.userId
        "linkedObjects"
        \.relationshipName
        \.primaryUserId
    }
}

extension OktaContracts5.Api.V1.Users.LinkedObjects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "linkedObjects"
        \.relationshipName
    }
}

extension OktaContracts5.Api.V1.Users.LinkedObjects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "linkedObjects"
        \.relationshipName
    }
}
