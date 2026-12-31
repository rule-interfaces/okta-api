public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGetSingleton: Hashable, Sendable, JSON.Coded {
        public var activated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var credentials: Okta.UserCredentials?
        public var id: String?
        @Named("lastLogin")
        public var lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("passwordChanged")
        public var passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.UserProfile?
        @Named("realmId")
        public var realmId: String?
        public var status: Okta.UserGetSingleton.Status?
        @Named("statusChanged")
        public var statusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("transitioningToStatus")
        public var transitioningToStatus: Okta.UserGetSingleton.TransitioningToStatus?
        public var type: Okta.UserGetSingleton.TypeValue?
        @Named("_embedded")
        public var embedded: Okta.UserGetSingleton.Embedded?
        @Named("_links")
        public var links: Okta.UserGetSingleton.Links?

        @inline(never)
        public init(
            activated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            credentials: Okta.UserCredentials? = nil,
            id: String? = nil,
            lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.UserProfile? = nil,
            realmId: String? = nil,
            status: Okta.UserGetSingleton.Status? = nil,
            statusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transitioningToStatus: Okta.UserGetSingleton.TransitioningToStatus? = nil,
            type: Okta.UserGetSingleton.TypeValue? = nil,
            embedded: Okta.UserGetSingleton.Embedded? = nil,
            links: Okta.UserGetSingleton.Links? = nil
        ) {
            self.activated = activated
            self.created = created
            self.credentials = credentials
            self.id = id
            self.lastLogin = lastLogin
            self.lastUpdated = lastUpdated
            self.passwordChanged = passwordChanged
            self.profile = profile
            self.realmId = realmId
            self.status = status
            self.statusChanged = statusChanged
            self.transitioningToStatus = transitioningToStatus
            self.type = type
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.UserGetSingleton.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEPROVISIONED": .deprovisioned
            case "LOCKED_OUT": .lockedOut
            case "PASSWORD_EXPIRED": .passwordExpired
            case "PROVISIONED": .provisioned
            case "RECOVERY": .recovery
            case "STAGED": .staged
            case "SUSPENDED": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deprovisioned: "DEPROVISIONED"
        case .lockedOut: "LOCKED_OUT"
        case .passwordExpired: "PASSWORD_EXPIRED"
        case .provisioned: "PROVISIONED"
        case .recovery: "RECOVERY"
        case .staged: "STAGED"
        case .suspended: "SUSPENDED"
        case .other(let value): value
        }
    }
}

extension Okta.UserGetSingleton.TransitioningToStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEPROVISIONED": .deprovisioned
            case "PROVISIONED": .provisioned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deprovisioned: "DEPROVISIONED"
        case .provisioned: "PROVISIONED"
        case .other(let value): value
        }
    }
}

extension Okta.UserGetSingleton {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deprovisioned
        case lockedOut
        case passwordExpired
        case provisioned
        case recovery
        case staged
        case suspended
        case other(String)
    }
}

extension Okta.UserGetSingleton {
    public enum TransitioningToStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deprovisioned
        case provisioned
        case other(String)
    }
}

extension Okta.UserGetSingleton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeValue: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Okta.UserGetSingleton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var blocks: [Okta.UserBlock]?
        @Rest
        public var additional: [String: JSON]

        public init(blocks: [Okta.UserBlock]? = nil, additional: [String: JSON] = [:]) {
            self.blocks = blocks
            self.additional = additional
        }
    }
}

extension Okta.UserGetSingleton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?
        public var activate: Okta.HrefObject?
        @Named("resetPassword")
        public var resetPassword: Okta.HrefObject?
        @Named("resetFactors")
        public var resetFactors: Okta.HrefObject?
        @Named("expirePassword")
        public var expirePassword: Okta.HrefObject?
        @Named("forgotPassword")
        public var forgotPassword: Okta.HrefObject?
        @Named("changeRecoveryQuestion")
        public var changeRecoveryQuestion: Okta.HrefObject?
        public var deactivate: Okta.HrefObject?
        public var reactivate: Okta.HrefObject?
        @Named("changePassword")
        public var changePassword: Okta.HrefObject?
        public var schema: Okta.HrefObject?
        public var suspend: Okta.HrefObject?
        public var unsuspend: Okta.HrefObject?
        public var unlock: Okta.HrefObject?
        public var type: Okta.HrefObject?

        @inline(never)
        public init(
            self _self: Okta.HrefObject? = nil,
            activate: Okta.HrefObject? = nil,
            resetPassword: Okta.HrefObject? = nil,
            resetFactors: Okta.HrefObject? = nil,
            expirePassword: Okta.HrefObject? = nil,
            forgotPassword: Okta.HrefObject? = nil,
            changeRecoveryQuestion: Okta.HrefObject? = nil,
            deactivate: Okta.HrefObject? = nil,
            reactivate: Okta.HrefObject? = nil,
            changePassword: Okta.HrefObject? = nil,
            schema: Okta.HrefObject? = nil,
            suspend: Okta.HrefObject? = nil,
            unsuspend: Okta.HrefObject? = nil,
            unlock: Okta.HrefObject? = nil,
            type: Okta.HrefObject? = nil
        ) {
            self.`self` = _self
            self.activate = activate
            self.resetPassword = resetPassword
            self.resetFactors = resetFactors
            self.expirePassword = expirePassword
            self.forgotPassword = forgotPassword
            self.changeRecoveryQuestion = changeRecoveryQuestion
            self.deactivate = deactivate
            self.reactivate = reactivate
            self.changePassword = changePassword
            self.schema = schema
            self.suspend = suspend
            self.unsuspend = unsuspend
            self.unlock = unlock
            self.type = type
        }
    }
}
