import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Meta.Schemas.Group {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.GroupSchema
            func create(_ request: OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Request.Create) async throws(Okta.Failure) -> Okta.GroupSchema
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.Group.Default: HTTP.Interface {}

extension OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/schemas/group/default"
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/meta/schemas/group/default"
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.Group.Default {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("$schema")
        public var schema: String?
        public var created: String?
        public var definitions: Okta.GroupSchemaDefinitions?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var name: String?
        public var properties: Okta.UserSchemaProperties?
        public var title: String?
        public var type: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        @inline(never)
        public init(
            schema: String? = nil,
            created: String? = nil,
            definitions: Okta.GroupSchemaDefinitions? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: String? = nil,
            name: String? = nil,
            properties: Okta.UserSchemaProperties? = nil,
            title: String? = nil,
            type: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.schema = schema
            self.created = created
            self.definitions = definitions
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.name = name
            self.properties = properties
            self.title = title
            self.type = type
            self.links = links
        }
    }
}
