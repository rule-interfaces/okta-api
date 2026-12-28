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

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(
                userId: String,
                roleAssignmentId: String,
                _ query: OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.Request.ListQuery
            ) async throws(Okta.Failure) -> [Okta.CatalogApplication]
            func replace(userId: String, roleAssignmentId: String) async throws(Okta.Failure)
            func replace(userId: String, roleAssignmentId: String, appName: String) async throws(Okta.Failure)
            func delete(userId: String, roleAssignmentId: String, appName: String) async throws(Okta.Failure)
            func replace(userId: String, roleAssignmentId: String, appName: String, appId: String) async throws(Okta.Failure)
            func delete(userId: String, roleAssignmentId: String, appName: String, appId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentIdAppName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        \.appName
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.DeleteUserIdRoleAssignmentIdAppName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        \.appName
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentIdAppNameAppId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/users"
        \.userId
        HTTP.Segment.Value<String>(after: "roles")
        "targets/catalog/apps"
        \.appName
        \.appId
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.DeleteUserIdRoleAssignmentIdAppNameAppId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        HTTP.Segment.Value<String>(after: "roles")
        "targets/catalog/apps"
        \.appName
        \.appId
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.Request {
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
