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

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrustedOrigins: TrustedOrigins.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts5.Api.V1.TrustedOrigins.Lifecycle { get }
            func list(_ query: OktaContracts5.Api.V1.TrustedOrigins.Request.ListQuery) async throws(Okta.Failure) -> [Okta.TrustedOrigin]
            func create(_ request: OktaContracts5.Api.V1.TrustedOrigins.Request.Create) async throws(Okta.Failure) -> Okta.TrustedOrigin
            func get(trustedOriginId: String) async throws(Okta.Failure) -> Okta.TrustedOrigin
            func replace(trustedOriginId: String, _ request: OktaContracts5.Api.V1.TrustedOrigins.Request.Replace) async throws(Okta.Failure) -> Okta.TrustedOrigin
            func delete(trustedOriginId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins: HTTP.Interface {}

extension OktaContracts5.Api.V1.TrustedOrigins.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/trustedOrigins"
        HTTP.Query.form(OktaContracts5.Api.V1.TrustedOrigins.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/trustedOrigins"
        HTTP.Body.json(OktaContracts5.Api.V1.TrustedOrigins.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/trustedOrigins"
        \.trustedOriginId
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/trustedOrigins"
        \.trustedOriginId
        HTTP.Body.json(OktaContracts5.Api.V1.TrustedOrigins.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/trustedOrigins"
        \.trustedOriginId
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins {
    public enum Request {}
}

extension OktaContracts5.Api.V1.TrustedOrigins.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var q: String?
        public var filter: String?
        public var after: String?
        public var limit: Int32?

        public init(q: String? = nil, filter: String? = nil, after: String? = nil, limit: Int32? = nil) {
            self.q = q
            self.filter = filter
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var origin: String?
        public var scopes: [Okta.TrustedOriginScope]?

        public init(name: String? = nil, origin: String? = nil, scopes: [Okta.TrustedOriginScope]? = nil) {
            self.name = name
            self.origin = origin
            self.scopes = scopes
        }
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBy")
        public var createdBy: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        public var name: String?
        public var origin: String?
        public var scopes: [Okta.TrustedOriginScope]?
        public var status: OktaContracts5.Api.V1.TrustedOrigins.Request.Replace.Status?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            name: String? = nil,
            origin: String? = nil,
            scopes: [Okta.TrustedOriginScope]? = nil,
            status: OktaContracts5.Api.V1.TrustedOrigins.Request.Replace.Status? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil
        ) {
            self.created = created
            self.createdBy = createdBy
            self.id = id
            self.lastUpdated = lastUpdated
            self.lastUpdatedBy = lastUpdatedBy
            self.name = name
            self.origin = origin
            self.scopes = scopes
            self.status = status
            self.links = links
        }
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension OktaContracts5.Api.V1.TrustedOrigins.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
