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
    public struct UserFactorYubikeyOtpToken: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastVerified")
        public var lastVerified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: [String: JSON]?
        public var status: Okta.UserFactorYubikeyOtpToken.Status?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.UserFactorLinks?

        @inline(never)
        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastVerified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: [String: JSON]? = nil,
            status: Okta.UserFactorYubikeyOtpToken.Status? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.UserFactorLinks? = nil
        ) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.lastVerified = lastVerified
            self.profile = profile
            self.status = status
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.UserFactorYubikeyOtpToken.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "UNASSIGNED": .unassigned
            case "ACTIVE": .active
            case "REVOKED": .revoked
            case "DELETED": .deleted
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .unassigned: "UNASSIGNED"
        case .active: "ACTIVE"
        case .revoked: "REVOKED"
        case .deleted: "DELETED"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorYubikeyOtpToken {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case unassigned
        case active
        case revoked
        case deleted
        case inactive
        case other(String)
    }
}
