import Coder_Macros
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

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Org.Contacts.Reply.List]
            func get(contactType: String) async throws(Okta.Failure) -> Okta.OrgContactUser
            func replace(contactType: String, _ request: OktaContracts4.Api.V1.Org.Contacts.Request.Replace) async throws(Okta.Failure) -> Okta.OrgContactUser
        }
    }
}

extension OktaContracts4.Api.V1.Org.Contacts: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Contacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/contacts"
    }
}

extension OktaContracts4.Api.V1.Org.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/contacts"
        \.contactType
    }
}

extension OktaContracts4.Api.V1.Org.Contacts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/org/contacts"
        \.contactType
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Contacts.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.Org.Contacts {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String?
        @Named("_links")
        public var links: OktaContracts4.Api.V1.Org.Contacts.Request.Replace.Links?

        public init(userId: String? = nil, links: OktaContracts4.Api.V1.Org.Contacts.Request.Replace.Links? = nil) {
            self.userId = userId
            self.links = links
        }
    }
}

extension OktaContracts4.Api.V1.Org.Contacts {
    public enum Reply {}
}

extension OktaContracts4.Api.V1.Org.Contacts.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case orgBillingContactType(Okta.OrgBillingContactType)
        indirect case orgTechnicalContactType(Okta.OrgTechnicalContactType)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Org.Contacts.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["contactType"] == .string("BILLING") { return .orgBillingContactType(try Okta.OrgBillingContactType.coder.parse(json: json)) }
                if json.isObject && json["contactType"] == .string("TECHNICAL") { return .orgTechnicalContactType(try Okta.OrgTechnicalContactType.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .orgBillingContactType(let value): try Okta.OrgBillingContactType.coder.json(value)
                case .orgTechnicalContactType(let value): try Okta.OrgTechnicalContactType.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Org.Contacts.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var user: Okta.HrefObjectUserLink?

        public init(user: Okta.HrefObjectUserLink? = nil) {
            self.user = user
        }
    }
}
