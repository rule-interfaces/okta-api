public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppServiceAccount: Hashable, Sendable, JSON.Coded {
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
        public var status: Okta.AppServiceAccount.Status?
        @Named("statusDetail")
        public var statusDetail: Okta.AppServiceAccount.StatusDetail?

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
            status: Okta.AppServiceAccount.Status? = nil,
            statusDetail: Okta.AppServiceAccount.StatusDetail? = nil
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

extension Okta.AppServiceAccount.Status {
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

extension Okta.AppServiceAccount.StatusDetail {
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

extension Okta.AppServiceAccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case error
        case info
        case noIssues
        case unsecured
        case other(String)
    }
}

extension Okta.AppServiceAccount {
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
