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

extension OktaContracts3.Api.V1.IdentitySources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var membership: OktaContracts3.Api.V1.IdentitySources.Groups.Membership { get }
            func create(identitySourceId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Groups.Request.Create) async throws(Okta.Failure) -> Okta.GroupsResponseSchema
            func get(identitySourceId: String, groupOrExternalId: String) async throws(Okta.Failure) -> Okta.GroupsResponseSchema
            func update(
                identitySourceId: String,
                groupOrExternalId: String,
                _ request: OktaContracts3.Api.V1.IdentitySources.Groups.Request.Update
            ) async throws(Okta.Failure) -> Okta.GroupsResponseSchema
            func delete(identitySourceId: String, groupOrExternalId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups: HTTP.Interface {}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "groups"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Groups.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/identity-sources"
        \.identitySourceId
        "groups"
        \.groupOrExternalId
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "groups"
        \.groupOrExternalId
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Groups.Request.Update.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/identity-sources"
        \.identitySourceId
        "groups"
        \.groupOrExternalId
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups {
    public enum Request {}
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        public var profile: Okta.IdentitySourceGroupProfileForUpsert?

        public init(externalId: String? = nil, profile: Okta.IdentitySourceGroupProfileForUpsert? = nil) {
            self.externalId = externalId
            self.profile = profile
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        public var profile: Okta.IdentitySourceGroupProfileForUpsert?

        public init(externalId: String? = nil, profile: Okta.IdentitySourceGroupProfileForUpsert? = nil) {
            self.externalId = externalId
            self.profile = profile
        }
    }
}
