import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1.IdentitySources.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Membership: Membership.Interface, Sendable {
        public protocol Interface {
            func get(
                identitySourceId: String,
                groupOrExternalId: String,
                _ query: OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request.GetQuery
            ) async throws(Okta.Failure) -> Okta.GroupMembershipsResponseSchema
            func create(identitySourceId: String, groupOrExternalId: String, _ request: OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request.Create) async throws(Okta.Failure)
            func delete(identitySourceId: String, groupOrExternalId: String, memberExternalId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Membership: HTTP.Interface {}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/identity-sources"
        \.identitySourceId
        "groups"
        \.groupOrExternalId
        "membership"
        HTTP.Query.form(OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/identity-sources"
        \.identitySourceId
        "groups"
        \.groupOrExternalId
        "membership"
        HTTP.Body.json(OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/identity-sources"
        \.identitySourceId
        "groups"
        \.groupOrExternalId
        "membership"
        \.memberExternalId
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Membership {
    public enum Request {}
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?

        public init(after: String? = nil, limit: Int32? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("memberExternalId")
        public var memberExternalId: String?

        public init(memberExternalId: String? = nil) {
            self.memberExternalId = memberExternalId
        }
    }
}
