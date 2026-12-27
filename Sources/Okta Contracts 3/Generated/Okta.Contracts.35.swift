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
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Owners: Owners.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: OktaContracts3.Api.V1.Groups.Owners.Request.ListQuery) async throws(Okta.Failure) -> [Okta.GroupOwner]
            func create(groupId: String, _ request: OktaContracts3.Api.V1.Groups.Owners.Request.Create) async throws(Okta.Failure) -> Okta.GroupOwner
            func delete(groupId: String, ownerId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Owners: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Owners.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/groups/rules/{}")
        "api/v1/groups"
        \.groupId
        "owners"
        HTTP.Query.form(OktaContracts3.Api.V1.Groups.Owners.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Owners.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/groups"
        \.groupId
        "owners"
        HTTP.Body.json(OktaContracts3.Api.V1.Groups.Owners.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Groups.Owners.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/groups"
        \.groupId
        "owners"
        \.ownerId
    }
}

extension OktaContracts3.Api.V1.Groups.Owners {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Groups.Owners.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var after: String?
        public var limit: Int32?

        public init(search: String? = nil, after: String? = nil, limit: Int32? = nil) {
            self.search = search
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Owners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: OktaContracts3.Api.V1.Groups.Owners.Request.Create.TypeValue?

        public init(id: String? = nil, type: OktaContracts3.Api.V1.Groups.Owners.Request.Create.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Owners.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP": .group
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "GROUP"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Owners.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case user
        case other(String)
    }
}
