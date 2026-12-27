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

extension OktaContracts3.Api.V1.Iam {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var permissions: OktaContracts3.Api.V1.Iam.Roles.Permissions { get }
            func get(_ query: OktaContracts3.Api.V1.Iam.Roles.Request.GetQuery) async throws(Okta.Failure) -> Okta.IamRoles
            func create(_ request: OktaContracts3.Api.V1.Iam.Roles.Request.Create) async throws(Okta.Failure) -> Okta.IamRole
            func get(roleIdOrLabel: String) async throws(Okta.Failure) -> Okta.IamRole
            func replace(roleIdOrLabel: String, _ request: OktaContracts3.Api.V1.Iam.Roles.Request.Replace) async throws(Okta.Failure) -> Okta.IamRole
            func delete(roleIdOrLabel: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Roles: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.Roles.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/roles"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.Roles.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/iam/roles"
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.Roles.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.GetRoleIdOrLabel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/roles"
        \.roleIdOrLabel
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/iam/roles"
        \.roleIdOrLabel
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.Roles.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/iam/roles"
        \.roleIdOrLabel
    }
}

extension OktaContracts3.Api.V1.Iam.Roles {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var label: String
        public var permissions: [String]

        public init(description: String, label: String, permissions: [String]) {
            self.description = description
            self.label = label
            self.permissions = permissions
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var label: String

        public init(description: String, label: String) {
            self.description = description
            self.label = label
        }
    }
}
