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
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var governance: OktaContracts5.Api.V1.Users.Roles.Governance { get }
            var targets: OktaContracts5.Api.V1.Users.Roles.Targets { get }
            func list(userId: String, _ query: OktaContracts5.Api.V1.Users.Roles.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts5.Api.V1.Users.Roles.Reply.List]
            func create(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Roles.Request.CreateQuery,
                _ request: OktaContracts5.Api.V1.Users.Roles.Request.CreateBody
            ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Roles.Reply.Create
            func get(userId: String, roleAssignmentId: String) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Roles.Reply.Get
            func delete(userId: String, roleAssignmentId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "roles"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Roles.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "roles"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Roles.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Roles.Request.CreateBody.self)
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        "roles"
        \.roleAssignmentId
    }
}

extension OktaContracts5.Api.V1.Users.Roles {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("disableNotifications")
        public var disableNotifications: Bool?

        public init(disableNotifications: Bool? = nil) {
            self.disableNotifications = disableNotifications
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case standardRoleAssignmentSchema(Okta.StandardRoleAssignmentSchema)
        indirect case customRoleAssignmentSchema(Okta.CustomRoleAssignmentSchema)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Roles {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.Users.Roles.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && (json["type"] == .string("API_ACCESS_MANAGEMENT_ADMIN")
                        || json["type"] == .string("APP_ADMIN")
                        || json["type"] == .string("GROUP_MEMBERSHIP_ADMIN")
                        || json["type"] == .string("HELP_DESK_ADMIN")
                        || json["type"] == .string("MOBILE_ADMIN")
                        || json["type"] == .string("ORG_ADMIN")
                        || json["type"] == .string("READ_ONLY_ADMIN")
                        || json["type"] == .string("REPORT_ADMIN")
                        || json["type"] == .string("SUPER_ADMIN")
                        || json["type"] == .string("USER_ADMIN"))
                {
                    return .standardRole(try Okta.StandardRole.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("WORKFLOWS_ADMIN")
                        || json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN")
                        || json["type"] == .string("CUSTOM"))
                {
                    return .customRole(try Okta.CustomRole.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standardRole(let value): try Okta.StandardRole.coder.json(value)
                case .customRole(let value): try Okta.CustomRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("CUSTOM") { return .customRoleAssignmentSchema(try Okta.CustomRoleAssignmentSchema.coder.parse(json: json)) }
                if json.isObject
                    && (json["type"] == .string("API_ACCESS_MANAGEMENT_ADMIN")
                        || json["type"] == .string("APP_ADMIN")
                        || json["type"] == .string("GROUP_MEMBERSHIP_ADMIN")
                        || json["type"] == .string("HELP_DESK_ADMIN")
                        || json["type"] == .string("ORG_ADMIN")
                        || json["type"] == .string("READ_ONLY_ADMIN")
                        || json["type"] == .string("REPORT_ADMIN")
                        || json["type"] == .string("SUPER_ADMIN")
                        || json["type"] == .string("USER_ADMIN")
                        || json["type"] == .string("WORKFLOWS_ADMIN")
                        || json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN"))
                {
                    return .standardRoleAssignmentSchema(try Okta.StandardRoleAssignmentSchema.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standardRoleAssignmentSchema(let value): try Okta.StandardRoleAssignmentSchema.coder.json(value)
                case .customRoleAssignmentSchema(let value): try Okta.CustomRoleAssignmentSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Reply.Create {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && (json["type"] == .string("API_ACCESS_MANAGEMENT_ADMIN")
                        || json["type"] == .string("APP_ADMIN")
                        || json["type"] == .string("GROUP_MEMBERSHIP_ADMIN")
                        || json["type"] == .string("HELP_DESK_ADMIN")
                        || json["type"] == .string("ORG_ADMIN")
                        || json["type"] == .string("READ_ONLY_ADMIN")
                        || json["type"] == .string("REPORT_ADMIN")
                        || json["type"] == .string("SUPER_ADMIN")
                        || json["type"] == .string("USER_ADMIN"))
                {
                    return .standardRole(try Okta.StandardRole.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("WORKFLOWS_ADMIN")
                        || json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN")
                        || json["type"] == .string("CUSTOM"))
                {
                    return .customRole(try Okta.CustomRole.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standardRole(let value): try Okta.StandardRole.coder.json(value)
                case .customRole(let value): try Okta.CustomRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && (json["type"] == .string("API_ACCESS_MANAGEMENT_ADMIN")
                        || json["type"] == .string("APP_ADMIN")
                        || json["type"] == .string("GROUP_MEMBERSHIP_ADMIN")
                        || json["type"] == .string("HELP_DESK_ADMIN")
                        || json["type"] == .string("ORG_ADMIN")
                        || json["type"] == .string("READ_ONLY_ADMIN")
                        || json["type"] == .string("REPORT_ADMIN")
                        || json["type"] == .string("SUPER_ADMIN")
                        || json["type"] == .string("USER_ADMIN"))
                {
                    return .standardRole(try Okta.StandardRole.coder.parse(json: json))
                }
                if json.isObject
                    && (json["type"] == .string("WORKFLOWS_ADMIN")
                        || json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN")
                        || json["type"] == .string("CUSTOM"))
                {
                    return .customRole(try Okta.CustomRole.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standardRole(let value): try Okta.StandardRole.coder.json(value)
                case .customRole(let value): try Okta.CustomRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
