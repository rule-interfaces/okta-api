public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(appId: String, _ query: OktaContracts1.Api.V1.Apps.Groups.Request.ListQuery) async throws(Okta.Failure) -> [Okta.ApplicationGroupAssignment]
            func get(appId: String, groupId: String, _ query: OktaContracts1.Api.V1.Apps.Groups.Request.GetQuery) async throws(Okta.Failure) -> Okta.ApplicationGroupAssignment
            func replace(appId: String, groupId: String, _ request: OktaContracts1.Api.V1.Apps.Groups.Request.Replace) async throws(Okta.Failure) -> Okta.ApplicationGroupAssignment
            func update(appId: String, groupId: String, _ request: [Okta.JsonPatchOperation]) async throws(Okta.Failure) -> Okta.ApplicationGroupAssignment
            func delete(appId: String, groupId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Groups: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "groups"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Groups.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "groups"
        \.groupId
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Groups.Request.GetQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/apps"
        \.appId
        "groups"
        \.groupId
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Groups.Request.Replace.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/apps"
        \.appId
        "groups"
        \.groupId
        HTTP.Body.json([Okta.JsonPatchOperation].self)
    }
}

extension OktaContracts1.Api.V1.Apps.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "groups"
        \.groupId
    }
}

extension OktaContracts1.Api.V1.Apps.Groups {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var after: String?
        public var limit: Int32?
        public var expand: String?

        public init(q: String? = nil, after: String? = nil, limit: Int32? = nil, expand: String? = nil) {
            self.q = q
            self.after = after
            self.limit = limit
            self.expand = expand
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Int64?
        public var profile: JSON?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: OktaContracts1.Api.V1.Apps.Groups.Request.Replace.Links?

        public init(
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Int64? = nil,
            profile: JSON? = nil,
            embedded: [String: JSON]? = nil,
            links: OktaContracts1.Api.V1.Apps.Groups.Request.Replace.Links? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.priority = priority
            self.profile = profile
            self.embedded = embedded
            self.links = links
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Groups.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var app: Okta.HrefObjectAppLink?
        public var group: Okta.HrefObjectGroupLink?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, app: Okta.HrefObjectAppLink? = nil, group: Okta.HrefObjectGroupLink? = nil) {
            self.`self` = _self
            self.app = app
            self.group = group
        }
    }
}
