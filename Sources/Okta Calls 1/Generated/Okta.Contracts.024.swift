public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(
                clientId: String,
                roleAssignmentId: String,
                _ query: OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.Request.ListQuery
            ) async throws(Okta.Failure) -> [Okta.CatalogApplication]
            func replace(clientId: String, roleAssignmentId: String, appName: String) async throws(Okta.Failure)
            func delete(clientId: String, roleAssignmentId: String, appName: String) async throws(Okta.Failure)
            func replace(clientId: String, roleAssignmentId: String, appName: String, appId: String) async throws(Okta.Failure)
            func delete(clientId: String, roleAssignmentId: String, appName: String, appId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps: HTTP.Interface {}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        HTTP.Query.form(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.Request.ListQuery.self)
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.ReplaceClientIdRoleAssignmentIdAppName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        \.appName
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.DeleteClientIdRoleAssignmentIdAppName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        \.appName
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.ReplaceClientIdRoleAssignmentIdAppNameAppId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "oauth2/v1/clients"
        \.clientId
        HTTP.Segment.Value<String>(after: "roles")
        "targets/catalog/apps"
        \.appName
        \.appId
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.DeleteClientIdRoleAssignmentIdAppNameAppId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "oauth2/v1/clients"
        \.clientId
        HTTP.Segment.Value<String>(after: "roles")
        "targets/catalog/apps"
        \.appName
        \.appId
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps {
    public enum Request {}
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}
