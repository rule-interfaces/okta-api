public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUser: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentials: Okta.AppUserCredentials?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        @Named("lastSync")
        public var lastSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("passwordChanged")
        public var passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: JSON?
        public var scope: Okta.AppUser.Scope?
        public var status: Okta.AppUser.Status?
        @Named("statusChanged")
        public var statusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("syncState")
        public var syncState: Okta.AppUser.SyncState?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.LinksAppAndUser?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentials: Okta.AppUserCredentials? = nil,
            externalId: String? = nil,
            id: String? = nil,
            lastSync: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: JSON? = nil,
            scope: Okta.AppUser.Scope? = nil,
            status: Okta.AppUser.Status? = nil,
            statusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            syncState: Okta.AppUser.SyncState? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.LinksAppAndUser? = nil
        ) {
            self.created = created
            self.credentials = credentials
            self.externalId = externalId
            self.id = id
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

extension Okta.AppUser.Scope {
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

extension Okta.AppUser.Status {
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

extension Okta.AppUser.SyncState {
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

extension Okta.AppUser {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case group
        case other(String)
    }
}

extension Okta.AppUser {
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

extension Okta.AppUser {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case error
        case outOfSync
        case synchronized
        case syncing
        case other(String)
    }
}
