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

extension OktaContracts.API.PrivilegedAccess.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.ListQuery) async throws(Okta.Failure) -> [Okta.AppServiceAccount]
            func create(_ request: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create) async throws(Okta.Failure) -> Okta.AppServiceAccount
            func get(id: String) async throws(Okta.Failure) -> Okta.AppServiceAccount
            func update(id: String, _ request: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Update) async throws(Okta.Failure) -> Okta.AppServiceAccount
            func delete(id: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts: HTTP.Interface {}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "privileged-access/api/v1/service-accounts"
        HTTP.Query.form(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.ListQuery.self)
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "privileged-access/api/v1/service-accounts"
        HTTP.Body.json(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.self)
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "privileged-access/api/v1/service-accounts"
        \.id
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "privileged-access/api/v1/service-accounts"
        \.id
        HTTP.Body.json(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Update.self)
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "privileged-access/api/v1/service-accounts"
        \.id
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts {
    public enum Request {}
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var match: String?

        public init(limit: Int64? = nil, after: String? = nil, match: String? = nil) {
            self.limit = limit
            self.after = after
            self.match = match
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("containerOrn")
        public var containerOrn: String
        public var name: String
        public var password: String
        public var username: String
        @Named("containerGlobalName")
        public var containerGlobalName: String?
        @Named("containerInstanceName")
        public var containerInstanceName: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ownerGroupIds")
        public var ownerGroupIds: [String]?
        @Named("ownerUserIds")
        public var ownerUserIds: [String]?
        public var status: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.Status?
        @Named("statusDetail")
        public var statusDetail: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.StatusDetail?

        public init(
            containerOrn: String,
            name: String,
            password: String,
            username: String,
            containerGlobalName: String? = nil,
            containerInstanceName: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ownerGroupIds: [String]? = nil,
            ownerUserIds: [String]? = nil,
            status: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.Status? = nil,
            statusDetail: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.StatusDetail? = nil
        ) {
            self.containerOrn = containerOrn
            self.name = name
            self.password = password
            self.username = username
            self.containerGlobalName = containerGlobalName
            self.containerInstanceName = containerInstanceName
            self.created = created
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.ownerGroupIds = ownerGroupIds
            self.ownerUserIds = ownerUserIds
            self.status = status
            self.statusDetail = statusDetail
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        @Named("ownerGroupIds")
        public var ownerGroupIds: [String]?
        @Named("ownerUserIds")
        public var ownerUserIds: [String]?

        public init(description: String? = nil, name: String? = nil, ownerGroupIds: [String]? = nil, ownerUserIds: [String]? = nil) {
            self.description = description
            self.name = name
            self.ownerGroupIds = ownerGroupIds
            self.ownerUserIds = ownerUserIds
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALERT": .alert
            case "ERROR": .error
            case "INFO": .info
            case "NO_ISSUES": .noIssues
            case "UNSECURED": .unsecured
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "ALERT"
        case .error: "ERROR"
        case .info: "INFO"
        case .noIssues: "NO_ISSUES"
        case .unsecured: "UNSECURED"
        case .other(let value): value
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create.StatusDetail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATION_FAILED": .creationFailed
            case "MISSING_PASSWORD": .missingPassword
            case "PENDING": .pending
            case "ROTATED": .rotated
            case "ROTATING": .rotating
            case "ROTATION_FAILED": .rotationFailed
            case "STAGED": .staged
            case "UNMANAGED": .unmanaged
            case "VAULTED": .vaulted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creationFailed: "CREATION_FAILED"
        case .missingPassword: "MISSING_PASSWORD"
        case .pending: "PENDING"
        case .rotated: "ROTATED"
        case .rotating: "ROTATING"
        case .rotationFailed: "ROTATION_FAILED"
        case .staged: "STAGED"
        case .unmanaged: "UNMANAGED"
        case .vaulted: "VAULTED"
        case .other(let value): value
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case error
        case info
        case noIssues
        case unsecured
        case other(String)
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Request.Create {
    public enum StatusDetail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creationFailed
        case missingPassword
        case pending
        case rotated
        case rotating
        case rotationFailed
        case staged
        case unmanaged
        case vaulted
        case other(String)
    }
}
