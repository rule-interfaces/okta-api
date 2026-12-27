import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Meta.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var linkedObjects: OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects { get }
            func get(schemaId: String) async throws(Okta.Failure) -> Okta.UserSchema
            func update(schemaId: String, _ request: OktaContracts4.Api.V1.Meta.Schemas.User.Request.Update) async throws(Okta.Failure) -> Okta.UserSchema
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User: HTTP.Interface {}

extension OktaContracts4.Api.V1.Meta.Schemas.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/meta/schemas/user/linkedObjects")
        "api/v1/meta/schemas/user"
        \.schemaId
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v1/meta/schemas/user/linkedObjects")
        "api/v1/meta/schemas/user"
        \.schemaId
        HTTP.Body.json(OktaContracts4.Api.V1.Meta.Schemas.User.Request.Update.self)
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.User {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Meta.Schemas.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("$schema")
        public var schema: String?
        public var created: String?
        public var definitions: Okta.UserSchemaDefinitions?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        public var name: String?
        public var properties: Okta.UserSchemaProperties?
        public var title: String?
        public var type: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            schema: String? = nil,
            created: String? = nil,
            definitions: Okta.UserSchemaDefinitions? = nil,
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
