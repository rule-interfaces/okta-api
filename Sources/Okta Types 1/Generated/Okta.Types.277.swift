public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLinkedEnrollment: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.AccountLinkedEnrollmentProfile?
        public var status: Okta.AccountLinkedEnrollment.Status?
        public var type: Okta.AccountLinkedEnrollment.TypeValue?
        @Named("_embedded")
        public var embedded: Okta.AccountLinkedEnrollmentEmbedded?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.AccountLinkedEnrollmentProfile? = nil,
            status: Okta.AccountLinkedEnrollment.Status? = nil,
            type: Okta.AccountLinkedEnrollment.TypeValue? = nil,
            embedded: Okta.AccountLinkedEnrollmentEmbedded? = nil
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.profile = profile
            self.status = status
            self.type = type
            self.embedded = embedded
        }
    }
}

extension Okta.AccountLinkedEnrollment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SUSPENDED": .suspended
            case "REVOKED": .revoked
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .suspended: "SUSPENDED"
        case .revoked: "REVOKED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Okta.AccountLinkedEnrollment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "platform_sso": .platformSso
            case "desktop_mfa": .desktopMfa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .platformSso: "platform_sso"
        case .desktopMfa: "desktop_mfa"
        case .other(let value): value
        }
    }
}

extension Okta.AccountLinkedEnrollment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case revoked
        case deleted
        case other(String)
    }
}

extension Okta.AccountLinkedEnrollment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case platformSso
        case desktopMfa
        case other(String)
    }
}
