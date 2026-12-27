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

extension OktaContracts3.Api.V1.Iam.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func get(roleIdOrLabel: String) async throws(Okta.Failure) -> Okta.Permissions
            func get(roleIdOrLabel: String, permissionType: String) async throws(Okta.Failure) -> Okta.Permission
            func update(roleIdOrLabel: String, permissionType: String, _ request: OktaContracts3.Api.V1.Iam.Roles.Permissions.Request.Update) async throws(Okta.Failure)
            func replace(roleIdOrLabel: String, permissionType: String, _ request: OktaContracts3.Api.V1.Iam.Roles.Permissions.Request.Replace) async throws(Okta.Failure) -> Okta.Permission
            func delete(roleIdOrLabel: String, permissionType: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions.GetRoleIdOrLabel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/roles"
        \.roleIdOrLabel
        "permissions"
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions.GetRoleIdOrLabelPermissionType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/roles"
        \.roleIdOrLabel
        "permissions"
        \.permissionType
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/iam/roles"
        \.roleIdOrLabel
        "permissions"
        \.permissionType
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.Roles.Permissions.Request.Update.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/iam/roles"
        \.roleIdOrLabel
        "permissions"
        \.permissionType
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.Roles.Permissions.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/iam/roles"
        \.roleIdOrLabel
        "permissions"
        \.permissionType
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.PermissionConditions?

        public init(conditions: Okta.PermissionConditions? = nil) {
            self.conditions = conditions
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var conditions: Okta.PermissionConditions?

        public init(conditions: Okta.PermissionConditions? = nil) {
            self.conditions = conditions
        }
    }
}
