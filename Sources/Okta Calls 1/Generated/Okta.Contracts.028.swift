public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts.API.Oauth2.V1.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var targets: OktaContracts.API.Oauth2.V1.Clients.Roles.Targets { get }
            func list(clientId: String) async throws(Okta.Failure) -> [OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.List]
            func create(clientId: String, _ request: OktaContracts.API.Oauth2.V1.Clients.Roles.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.Create
            func get(clientId: String, roleAssignmentId: String) async throws(Okta.Failure) -> OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.Get
            func delete(clientId: String, roleAssignmentId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles: HTTP.Interface {}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth2/v1/clients"
        \.clientId
        "roles"
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth2/v1/clients"
        \.clientId
        "roles"
        HTTP.Body.json(OktaContracts.API.Oauth2.V1.Clients.Roles.Request.CreateBody.self)
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "oauth2/v1/clients"
        \.clientId
        "roles"
        \.roleAssignmentId
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles {
    public enum Request {}
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case standardRoleAssignmentSchema(Okta.StandardRoleAssignmentSchema)
        indirect case customRoleAssignmentSchema(Okta.CustomRoleAssignmentSchema)
        case other(JSON)
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles {
    public enum Reply {}
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.List {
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
                    && (json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN")
                        || json["type"] == .string("WORKFLOWS_ADMIN")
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

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Request.CreateBody {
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
                        || json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN")
                        || json["type"] == .string("WORKFLOWS_ADMIN"))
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

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.Create {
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
                    && (json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN")
                        || json["type"] == .string("WORKFLOWS_ADMIN")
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

extension OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.Get {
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
                    && (json["type"] == .string("ACCESS_CERTIFICATIONS_ADMIN")
                        || json["type"] == .string("ACCESS_REQUESTS_ADMIN")
                        || json["type"] == .string("WORKFLOWS_ADMIN")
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
