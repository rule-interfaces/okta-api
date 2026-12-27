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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(appId: String, _ query: OktaContracts1.Api.V1.Apps.Users.Request.ListQuery) async throws(Okta.Failure) -> [Okta.AppUser]
            func create(appId: String, _ request: OktaContracts1.Api.V1.Apps.Users.Request.Create) async throws(Okta.Failure) -> Okta.AppUser
            func get(appId: String, userId: String, _ query: OktaContracts1.Api.V1.Apps.Users.Request.GetQuery) async throws(Okta.Failure) -> Okta.AppUser
            func update(appId: String, userId: String, _ request: Okta.AppUserUpdateRequest) async throws(Okta.Failure) -> Okta.AppUser
            func delete(appId: String, userId: String, _ query: OktaContracts1.Api.V1.Apps.Users.Request.DeleteQuery) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "users"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Users.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "users"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Users.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "users"
        \.userId
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Users.Request.GetQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "users"
        \.userId
        HTTP.Body.json(Okta.AppUserUpdateRequest.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "users"
        \.userId
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Users.Request.DeleteQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Users {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?
        public var q: String?
        public var expand: String?

        public init(after: String? = nil, limit: Int32? = nil, q: String? = nil, expand: String? = nil) {
            self.after = after
            self.limit = limit
            self.q = q
            self.expand = expand
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentials: Okta.AppUserCredentials?
        @Named("externalId")
        public var externalId: String?
        @Named("lastSync")
        public var lastSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("passwordChanged")
        public var passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: JSON?
        public var scope: OktaContracts1.Api.V1.Apps.Users.Request.Create.Scope?
        public var status: OktaContracts1.Api.V1.Apps.Users.Request.Create.Status?
        @Named("statusChanged")
        public var statusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("syncState")
        public var syncState: OktaContracts1.Api.V1.Apps.Users.Request.Create.SyncState?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.LinksAppAndUser?

        public init(
            id: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentials: Okta.AppUserCredentials? = nil,
            externalId: String? = nil,
            lastSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: JSON? = nil,
            scope: OktaContracts1.Api.V1.Apps.Users.Request.Create.Scope? = nil,
            status: OktaContracts1.Api.V1.Apps.Users.Request.Create.Status? = nil,
            statusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            syncState: OktaContracts1.Api.V1.Apps.Users.Request.Create.SyncState? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.LinksAppAndUser? = nil
        ) {
            self.id = id
            self.created = created
            self.credentials = credentials
            self.externalId = externalId
            self.lastSync = lastSync
            self.lastUpdated = lastUpdated
            self.passwordChanged = passwordChanged
            self.profile = profile
            self.scope = scope
            self.status = status
            self.statusChanged = statusChanged
            self.syncState = syncState
            self.embedded = embedded
            self.links = links
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("sendEmail")
        public var sendEmail: Bool?

        public init(sendEmail: Bool? = nil) {
            self.sendEmail = sendEmail
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USER": .user
            case "GROUP": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "USER"
        case .group: "GROUP"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "APPROVED": .approved
            case "DEPROVISIONED": .deprovisioned
            case "IMPLICIT": .implicit
            case "IMPORTED": .imported
            case "INACTIVE": .inactive
            case "MATCHED": .matched
            case "PENDING": .pending
            case "PROVISIONED": .provisioned
            case "REVOKED": .revoked
            case "STAGED": .staged
            case "SUSPENDED": .suspended
            case "UNASSIGNED": .unassigned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .approved: "APPROVED"
        case .deprovisioned: "DEPROVISIONED"
        case .implicit: "IMPLICIT"
        case .imported: "IMPORTED"
        case .inactive: "INACTIVE"
        case .matched: "MATCHED"
        case .pending: "PENDING"
        case .provisioned: "PROVISIONED"
        case .revoked: "REVOKED"
        case .staged: "STAGED"
        case .suspended: "SUSPENDED"
        case .unassigned: "UNASSIGNED"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request.Create.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ERROR": .error
            case "OUT_OF_SYNC": .outOfSync
            case "SYNCHRONIZED": .synchronized
            case "SYNCING": .syncing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .error: "ERROR"
        case .outOfSync: "OUT_OF_SYNC"
        case .synchronized: "SYNCHRONIZED"
        case .syncing: "SYNCING"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case group
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case approved
        case deprovisioned
        case implicit
        case imported
        case inactive
        case matched
        case pending
        case provisioned
        case revoked
        case staged
        case suspended
        case unassigned
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Apps.Users.Request.Create {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case error
        case outOfSync
        case synchronized
        case syncing
        case other(String)
    }
}
