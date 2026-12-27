public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Meta.Types {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [Okta.UserType]
            func create(_ request: OktaContracts4.Api.V1.Meta.Types.User.Request.Create) async throws(Okta.Failure) -> Okta.UserType
            func get(typeId: String) async throws(Okta.Failure) -> Okta.UserType
            func update(typeId: String, _ request: OktaContracts4.Api.V1.Meta.Types.User.Request.Update) async throws(Okta.Failure) -> Okta.UserType
            func replace(typeId: String, _ request: OktaContracts4.Api.V1.Meta.Types.User.Request.Replace) async throws(Okta.Failure) -> Okta.UserType
            func delete(typeId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User: HTTP.Interface {}

extension OktaContracts4.Api.V1.Meta.Types.User.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/types/user"
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/meta/types/user"
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Types.User.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/types/user"
        \.typeId
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/meta/types/user"
        \.typeId
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Types.User.Request.Update.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/meta/types/user"
        \.typeId
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Types.User.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/meta/types/user"
        \.typeId
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Meta.Types.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var name: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBy")
        public var createdBy: String?
        public var `default`: Bool?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("_links")
        public var links: Okta.UserTypeLinks?

        public init(
            displayName: String,
            name: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            default: Bool? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            links: Okta.UserTypeLinks? = nil
        ) {
            self.displayName = displayName
            self.name = name
            self.created = created
            self.createdBy = createdBy
            self.`default` = `default`
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.lastUpdatedBy = lastUpdatedBy
            self.links = links
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("displayName")
        public var displayName: String?

        public init(description: String? = nil, displayName: String? = nil) {
            self.description = description
            self.displayName = displayName
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Types.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("displayName")
        public var displayName: String
        public var name: String

        public init(description: String, displayName: String, name: String) {
            self.description = description
            self.displayName = displayName
            self.name = name
        }
    }
}
