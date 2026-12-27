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
    public struct TrustedOrigin: Hashable, Sendable, JSON.Coded {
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
        public var status: Okta.TrustedOrigin.Status?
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
            status: Okta.TrustedOrigin.Status? = nil,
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

extension Okta.TrustedOrigin.Status {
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

extension Okta.TrustedOrigin {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
