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

extension OktaContracts3.Api.V1.IdentitySources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func create(identitySourceId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Users.Request.Create) async throws(Okta.Failure)
            func get(identitySourceId: String, externalId: String) async throws(Okta.Failure) -> Okta.UserResponseSchema
            func replace(identitySourceId: String, externalId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Users.Request.Replace) async throws(Okta.Failure) -> Okta.UserResponseSchema
            func update(identitySourceId: String, externalId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Users.Request.Update) async throws(Okta.Failure) -> Okta.UserResponseSchema
            func delete(identitySourceId: String, externalId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users: HTTP.Interface {}

extension OktaContracts3.Api.V1.IdentitySources.Users.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "users"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Users.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/identity-sources"
        \.identitySourceId
        "users"
        \.externalId
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/identity-sources"
        \.identitySourceId
        "users"
        \.externalId
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Users.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/identity-sources"
        \.identitySourceId
        "users"
        \.externalId
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Users.Request.Update.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/identity-sources"
        \.identitySourceId
        "users"
        \.externalId
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users {
    public enum Request {}
}

extension OktaContracts3.Api.V1.IdentitySources.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        public var profile: Okta.IdentitySourceUserProfileForUpsertRequired?

        public init(externalId: String? = nil, profile: Okta.IdentitySourceUserProfileForUpsertRequired? = nil) {
            self.externalId = externalId
            self.profile = profile
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        public var profile: Okta.IdentitySourceUserProfileForUpsertRequired?

        public init(externalId: String? = nil, profile: Okta.IdentitySourceUserProfileForUpsertRequired? = nil) {
            self.externalId = externalId
            self.profile = profile
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.IdentitySourceUserProfileForUpsertRequired?

        public init(profile: Okta.IdentitySourceUserProfileForUpsertRequired? = nil) {
            self.profile = profile
        }
    }
}
