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
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(identitySourceId: String) async throws(Okta.Failure) -> [Okta.IdentitySourceSession]
            func create(identitySourceId: String) async throws(Okta.Failure) -> Okta.IdentitySourceSession
            func get(identitySourceId: String, sessionId: String) async throws(Okta.Failure) -> Okta.IdentitySourceSession
            func delete(identitySourceId: String, sessionId: String) async throws(Okta.Failure)
            func bulkDelete(identitySourceId: String, sessionId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkDelete) async throws(Okta.Failure)
            func bulkGroupMembershipsDelete(
                identitySourceId: String,
                sessionId: String,
                _ request: OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsDelete
            ) async throws(Okta.Failure)
            func bulkGroupMembershipsUpsert(
                identitySourceId: String,
                sessionId: String,
                _ request: OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsUpsert
            ) async throws(Okta.Failure)
            func bulkGroupsDelete(identitySourceId: String, sessionId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsDelete) async throws(Okta.Failure)
            func bulkGroupsUpsert(identitySourceId: String, sessionId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsUpsert) async throws(Okta.Failure)
            func bulkUpsert(identitySourceId: String, sessionId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkUpsert) async throws(Okta.Failure)
            func startImport(identitySourceId: String, sessionId: String) async throws(Okta.Failure) -> Okta.IdentitySourceSession
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions: HTTP.Interface {}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.BulkDelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
        "bulk-delete"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkDelete.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupMembershipsDelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
        "bulk-group-memberships-delete"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsDelete.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupMembershipsUpsert: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
        "bulk-group-memberships-upsert"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsUpsert.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupsDelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
        "bulk-groups-delete"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsDelete.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupsUpsert: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
        "bulk-groups-upsert"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsUpsert.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.BulkUpsert: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
        "bulk-upsert"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkUpsert.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.StartImport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "sessions"
        \.sessionId
        "start-import"
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions {
    public enum Request {}
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkDelete: Hashable, Sendable, JSON.Coded {
        @Named("entityType")
        public var entityType: String?
        public var profiles: [Okta.IdentitySourceUserProfileForDelete]?

        public init(entityType: String? = nil, profiles: [Okta.IdentitySourceUserProfileForDelete]? = nil) {
            self.entityType = entityType
            self.profiles = profiles
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkGroupMembershipsDelete: Hashable, Sendable, JSON.Coded {
        public var memberships: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsDelete.Memberships]?

        public init(memberships: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsDelete.Memberships]? = nil) {
            self.memberships = memberships
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkGroupMembershipsUpsert: Hashable, Sendable, JSON.Coded {
        public var memberships: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsUpsert.Memberships]?

        public init(memberships: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsUpsert.Memberships]? = nil) {
            self.memberships = memberships
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkGroupsDelete: Hashable, Sendable, JSON.Coded {
        @Named("externalIds")
        public var externalIds: [String]?

        public init(externalIds: [String]? = nil) {
            self.externalIds = externalIds
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkGroupsUpsert: Hashable, Sendable, JSON.Coded {
        public var profiles: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsUpsert.Profiles]?

        public init(profiles: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsUpsert.Profiles]? = nil) {
            self.profiles = profiles
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUpsert: Hashable, Sendable, JSON.Coded {
        @Named("entityType")
        public var entityType: String?
        public var profiles: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkUpsert.Profiles]?

        public init(entityType: String? = nil, profiles: [OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkUpsert.Profiles]? = nil) {
            self.entityType = entityType
            self.profiles = profiles
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsDelete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Memberships: Hashable, Sendable, JSON.Coded {
        @Named("groupExternalId")
        public var groupExternalId: String?
        @Named("memberExternalIds")
        public var memberExternalIds: [String]?

        public init(groupExternalId: String? = nil, memberExternalIds: [String]? = nil) {
            self.groupExternalId = groupExternalId
            self.memberExternalIds = memberExternalIds
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupMembershipsUpsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Memberships: Hashable, Sendable, JSON.Coded {
        @Named("groupExternalId")
        public var groupExternalId: String?
        @Named("memberExternalIds")
        public var memberExternalIds: [String]?

        public init(groupExternalId: String? = nil, memberExternalIds: [String]? = nil) {
            self.groupExternalId = groupExternalId
            self.memberExternalIds = memberExternalIds
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkGroupsUpsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profiles: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        public var profile: Okta.IdentitySourceGroupProfileForUpsert?

        public init(externalId: String? = nil, profile: Okta.IdentitySourceGroupProfileForUpsert? = nil) {
            self.externalId = externalId
            self.profile = profile
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Sessions.Request.BulkUpsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profiles: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        public var profile: Okta.IdentitySourceUserProfileForUpsert?

        public init(externalId: String? = nil, profile: Okta.IdentitySourceUserProfileForUpsert? = nil) {
            self.externalId = externalId
            self.profile = profile
        }
    }
}
