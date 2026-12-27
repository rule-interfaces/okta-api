import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts3.Api.V1.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var targets: OktaContracts3.Api.V1.Groups.Roles.Targets { get }
            func list(groupId: String, _ query: OktaContracts3.Api.V1.Groups.Roles.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts3.Api.V1.Groups.Roles.Reply.List]
            func create(
                groupId: String,
                _ query: OktaContracts3.Api.V1.Groups.Roles.Request.CreateQuery,
                _ request: OktaContracts3.Api.V1.Groups.Roles.Request.CreateBody
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply>
            func get(groupId: String, roleAssignmentId: String) async throws(Okta.Failure) -> OktaContracts3.Api.V1.Groups.Roles.Reply.Get
            func delete(groupId: String, roleAssignmentId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Roles: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/groups/rules/{}")
        "api/v1/groups"
        \.groupId
        "roles"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Roles.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/groups"
        \.groupId
        "roles"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Roles.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts3.Api.V1.Groups.Roles.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply>>, Okta.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply.coder), or: Okta.Failure.refusal)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups"
        \.groupId
        "roles"
        \.roleAssignmentId
    }
}

extension OktaContracts3.Api.V1.Groups.Roles {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("disableNotifications")
        public var disableNotifications: Bool?

        public init(disableNotifications: Bool? = nil) {
            self.disableNotifications = disableNotifications
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case standardRoleAssignmentSchema(Okta.StandardRoleAssignmentSchema)
        indirect case customRoleAssignmentSchema(Okta.CustomRoleAssignmentSchema)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles {
    public enum Reply {}
}

extension OktaContracts3.Api.V1.Groups.Roles.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(OktaContracts3.Api.V1.Groups.Roles.Reply.Create)
        case created
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case standardRole(Okta.StandardRole)
        indirect case customRole(Okta.CustomRole)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Reply.List {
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

extension OktaContracts3.Api.V1.Groups.Roles.Request.CreateBody {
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

extension OktaContracts3.Api.V1.Groups.Roles.Reply.Create {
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

extension OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(OktaContracts3.Api.V1.Groups.Roles.Reply.Create.coder).parse(&reply))
                case 201: .created
                default: throw .malformed
                }
            },
            writing: { (value: OktaContracts3.Api.V1.Groups.Roles.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(OktaContracts3.Api.V1.Groups.Roles.Reply.Create.coder).serialize(value, into: &reply)
                case (.created, 201): break
                default: throw .unprintable
                }
            }
        )
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Reply.Get {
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
