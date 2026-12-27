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

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrincipalRateLimits: PrincipalRateLimits.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts4.Api.V1.PrincipalRateLimits.Request.ListQuery) async throws(Okta.Failure) -> [Okta.PrincipalRateLimitEntity]
            func create(_ request: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create) async throws(Okta.Failure) -> Okta.PrincipalRateLimitEntity
            func get(principalRateLimitId: String) async throws(Okta.Failure) -> Okta.PrincipalRateLimitEntity
            func replace(principalRateLimitId: String, _ request: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace) async throws(Okta.Failure) -> Okta.PrincipalRateLimitEntity
        }
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits: HTTP.Interface {}

extension OktaContracts4.Api.V1.PrincipalRateLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/principal-rate-limits"
        HTTP.Query.form(OktaContracts4.Api.V1.PrincipalRateLimits.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/principal-rate-limits"
        HTTP.Body.json(OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/principal-rate-limits"
        \.principalRateLimitId
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/principal-rate-limits"
        \.principalRateLimitId
        HTTP.Body.json(OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits {
    public enum Request {}
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String
        public var after: String?
        public var limit: Int32?

        public init(filter: String, after: String? = nil, limit: Int32? = nil) {
            self.filter = filter
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("principalId")
        public var principalId: String
        @Named("principalType")
        public var principalType: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create.PrincipalType
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("defaultConcurrencyPercentage")
        public var defaultConcurrencyPercentage: Int64?
        @Named("defaultPercentage")
        public var defaultPercentage: Int64?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("orgId")
        public var orgId: String?

        public init(
            principalId: String,
            principalType: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create.PrincipalType,
            createdBy: String? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultConcurrencyPercentage: Int64? = nil,
            defaultPercentage: Int64? = nil,
            id: String? = nil,
            lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            orgId: String? = nil
        ) {
            self.principalId = principalId
            self.principalType = principalType
            self.createdBy = createdBy
            self.createdDate = createdDate
            self.defaultConcurrencyPercentage = defaultConcurrencyPercentage
            self.defaultPercentage = defaultPercentage
            self.id = id
            self.lastUpdate = lastUpdate
            self.lastUpdatedBy = lastUpdatedBy
            self.orgId = orgId
        }
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("principalId")
        public var principalId: String
        @Named("principalType")
        public var principalType: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace.PrincipalType
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("defaultConcurrencyPercentage")
        public var defaultConcurrencyPercentage: Int64?
        @Named("defaultPercentage")
        public var defaultPercentage: Int64?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("orgId")
        public var orgId: String?

        public init(
            principalId: String,
            principalType: OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace.PrincipalType,
            createdBy: String? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultConcurrencyPercentage: Int64? = nil,
            defaultPercentage: Int64? = nil,
            id: String? = nil,
            lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            orgId: String? = nil
        ) {
            self.principalId = principalId
            self.principalType = principalType
            self.createdBy = createdBy
            self.createdDate = createdDate
            self.defaultConcurrencyPercentage = defaultConcurrencyPercentage
            self.defaultPercentage = defaultPercentage
            self.id = id
            self.lastUpdate = lastUpdate
            self.lastUpdatedBy = lastUpdatedBy
            self.orgId = orgId
        }
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create.PrincipalType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OAUTH_CLIENT": .oauthClient
            case "SSWS_TOKEN": .sswsToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauthClient: "OAUTH_CLIENT"
        case .sswsToken: "SSWS_TOKEN"
        case .other(let value): value
        }
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Request.Create {
    public enum PrincipalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauthClient
        case sswsToken
        case other(String)
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace.PrincipalType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OAUTH_CLIENT": .oauthClient
            case "SSWS_TOKEN": .sswsToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauthClient: "OAUTH_CLIENT"
        case .sswsToken: "SSWS_TOKEN"
        case .other(let value): value
        }
    }
}

extension OktaContracts4.Api.V1.PrincipalRateLimits.Request.Replace {
    public enum PrincipalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauthClient
        case sswsToken
        case other(String)
    }
}
