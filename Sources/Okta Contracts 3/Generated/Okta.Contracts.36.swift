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

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(
                groupId: String,
                roleAssignmentId: String,
                _ query: OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.Request.ListQuery
            ) async throws(Okta.Failure) -> [Okta.CatalogApplication]
            func replace(groupId: String, roleAssignmentId: String, appName: String) async throws(Okta.Failure)
            func delete(groupId: String, roleAssignmentId: String, appName: String) async throws(Okta.Failure)
            func replace(groupId: String, roleAssignmentId: String, appName: String, appId: String) async throws(Okta.Failure)
            func delete(groupId: String, roleAssignmentId: String, appName: String, appId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.ReplaceGroupIdRoleAssignmentIdAppName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        \.appName
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.DeleteGroupIdRoleAssignmentIdAppName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
        "targets/catalog/apps"
        \.appName
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.ReplaceGroupIdRoleAssignmentIdAppNameAppId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/groups"
        \.groupId
        HTTP.Segment.Value<String>(after: "roles")
        "targets/catalog/apps"
        \.appName
        \.appId
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.DeleteGroupIdRoleAssignmentIdAppNameAppId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups"
        \.groupId
        HTTP.Segment.Value<String>(after: "roles")
        "targets/catalog/apps"
        \.appName
        \.appId
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.Request {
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
